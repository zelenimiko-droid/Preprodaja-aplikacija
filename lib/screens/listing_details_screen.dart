import 'package:material_ui/material_ui.dart';
import '../models/listing.dart';
import '../theme/app_theme.dart';
import '../widgets/category_icon.dart';

class ListingDetailsScreen extends StatefulWidget {
  final Listing listing;

  const ListingDetailsScreen({super.key, required this.listing});

  @override
  State<ListingDetailsScreen> createState() => _ListingDetailsScreenState();
}

class _ListingDetailsScreenState extends State<ListingDetailsScreen> {
  bool _favorite = false;

  void _toggleFavorite() {
    setState(() => _favorite = !_favorite);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _favorite ? 'Oglas je dodat u praćene' : 'Oglas je uklonjen iz praćenih',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _contactSeller() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Poruka za ${widget.listing.sellerName} biće dostupna uskoro'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.listing;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalji oglasa'),
        actions: [
          IconButton(
            icon: Icon(_favorite ? Icons.favorite : Icons.favorite_border),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: ListView(
        children: [
          Container(
            height: 220,
            color: AppColors.surface,
            child: Icon(categoryIcon(l.category),
                size: 100, color: AppColors.accent),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.title,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${l.price.toStringAsFixed(0)} RSD',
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
                    _infoChip(l.category),
                    _infoChip(l.condition),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined,
                        color: AppColors.accent, size: 20),
                    const SizedBox(width: 4),
                    Text(l.city,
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
                  l.description,
                  style: const TextStyle(color: AppColors.text, height: 1.4),
                ),
                const Divider(height: 32, color: Colors.white24),
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColors.accent,
                      foregroundColor: Colors.black,
                      child: Text(l.sellerName[0]),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.sellerName,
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
            onPressed: _contactSeller,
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