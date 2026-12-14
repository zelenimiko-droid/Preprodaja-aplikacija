import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/listing_card.dart';
import 'listing_details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = context.watch<FavoritesProvider>().items;
    return Scaffold(
      appBar: AppBar(title: const Text('Praćeni oglasi')),
      body: items.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border,
                      size: 64, color: AppColors.accent),
                  SizedBox(height: 12),
                  Text(
                    'Još nema praćenih oglasa',
                    style: TextStyle(color: AppColors.text, fontSize: 16),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Tapni srce na oglasu da ga sačuvaš',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemCount: items.length,
              itemBuilder: (context, i) => ListingCard(
                listing: items[i],
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ListingDetailsScreen(listing: items[i]),
                  ),
                ),
              ),
            ),
    );
  }
}