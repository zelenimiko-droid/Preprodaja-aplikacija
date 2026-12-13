import 'package:material_ui/material_ui.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Praćeni oglasi')),
      body: const Center(child: Text('Praćeni')),
    );
  }
}