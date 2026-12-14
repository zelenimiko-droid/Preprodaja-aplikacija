import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/listings_provider.dart';
import '../services/listing_service.dart';
import '../widgets/listing_card.dart';
import '../theme/app_theme.dart';
import 'listing_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ListingsProvider>();
    final listings = _selectedCategory == null
        ? provider.items
        : provider.items.where((l) => l.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Preprodaja')),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: [
                _chip('Sve', null),
                for (final c in ListingService.categories) _chip(c, c),
              ],
            ),
          ),
          Expanded(child: _buildContent(provider, listings)),
        ],
      ),
    );
  }

  Widget _buildContent(ListingsProvider provider, List listings) {
    if (provider.loading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.accent),
      );
    }
    if (provider.error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(provider.error!),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: provider.load,
              child: const Text('Pokušaj ponovo'),
            ),
          ],
        ),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemCount: listings.length,
      itemBuilder: (context, i) => ListingCard(
        listing: listings[i],
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ListingDetailsScreen(listing: listings[i]),
          ),
        ),
      ),
    );
  }

  Widget _chip(String label, String? category) {
    final selected = _selectedCategory == category;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        showCheckmark: false,
        backgroundColor: AppColors.surface,
        selectedColor: AppColors.accent,
        labelStyle: TextStyle(
          color: selected ? Colors.black : AppColors.text,
          fontWeight: FontWeight.w600,
        ),
        onSelected: (_) => setState(() => _selectedCategory = category),
      ),
    );
  }
}