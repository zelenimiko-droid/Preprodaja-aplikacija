import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/listing.dart';
import '../providers/auth_provider.dart';
import '../providers/favorites_provider.dart';
import '../providers/listings_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/category_icon.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  Future<void> _confirmDelete(BuildContext context, Listing listing) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Brisanje oglasa'),
        content: Text('Da li sigurno želiš da obrišeš "${listing.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Otkaži'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Obriši'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    await context.read<ListingsProvider>().removeListing(listing.id);
    if (!context.mounted) return;
    context.read<FavoritesProvider>().removeById(listing.id);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Oglas je obrisan')),
    );
  }

  Widget _stat(String label, int value) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              '$value',
              style: const TextStyle(
                color: AppColors.accent,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(color: AppColors.text)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final items = context.watch<ListingsProvider>().items;
    final favoritesCount = context.watch<FavoritesProvider>().items.length;

    if (!auth.isAdmin) {
      return Scaffold(
        appBar: AppBar(title: const Text('Admin panel')),
        body: const Center(child: Text('Nemaš pristup ovoj stranici')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Admin panel')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(child: _stat('Ukupno oglasa', items.length)),
                const SizedBox(width: 12),
                Expanded(child: _stat('Praćenih oglasa', favoritesCount)),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) =>
                  const Divider(height: 1, color: Colors.white24),
              itemBuilder: (context, i) {
                final l = items[i];
                return ListTile(
                  leading: Icon(categoryIcon(l.category),
                      color: AppColors.accent),
                  title: Text(
                    l.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    '${l.category} • ${l.city} • ${l.sellerName}',
                    style: const TextStyle(color: Colors.white70),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline,
                        color: Colors.redAccent),
                    onPressed: () => _confirmDelete(context, l),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}