import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/listing.dart';
import '../providers/favorites_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/category_icon.dart';

class ListingDetailsScreen extends StatelessWidget {
  final Listing listing;

  const ListingDetailsScreen({super.key, required this.listing});

  void _toggleFavorite(BuildContext context) {
    final favorites = context.read<FavoritesProvider>();
    favorites.toggle(listing);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          favorites.isFavorite(listing)
              ? 'Oglas je dodat u praćene'
              : 'Oglas je uklonjen iz praćenih',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _contactSeller(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Poruka za ${listing.sellerName} biće dostupna uskoro'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.watch<FavoritesProvider>().isFavorite(listing);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalji oglasa'),
        actions: [
          IconButton(
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            onPressed: () => _toggleFavorite(context),
          ),
        ],
      ),
      body: ListView(
        children: [
          Container(
            height: 220,
            color: AppColors.surface,
            child: Icon(categoryIcon(listing.category),
                size: 100, color: AppColors.accent),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  listing.title,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${listing.price.toStringAsFixed(0)} RSD',
                  style: const TextStyle(
                    color: AppColors.accent,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    _infoChip(listing.category),
                    _infoChip(listing.condition),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined,
                        color: AppColors.accent, size: 20),
                    const SizedBox(width: 4),
                    Text(listing.city,
                        style: const TextStyle(color: Colors.white70)),
                  ],
                ),
                const Divider(height: 32, color: Colors.white24),
                const Text(
                  'Opis',
                  style: TextStyle(
                    color: AppColors.accent,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  listing.description,
                  style: const TextStyle(color: AppColors.text, height: 1.4),
                ),
                const Divider(height: 32, color: Colors.white24),
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColors.accent,
                      foregroundColor: Colors.black,
                      child: Text(listing.sellerName[0]),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          listing.sellerName,
                          style: const TextStyle(
                            color: AppColors.text,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Text(
                          'Prodavac',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            onPressed: () => _contactSeller(context),
            icon: const Icon(Icons.chat_bubble_outline),
            label: const Text('Kontaktiraj prodavca'),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoChip(String label) {
    return Chip(
      label: Text(label),
      backgroundColor: AppColors.surface,
      side: BorderSide.none,
      labelStyle: const TextStyle(color: AppColors.text),
    );
  }
}