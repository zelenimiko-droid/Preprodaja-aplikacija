import 'package:material_ui/material_ui.dart';

class CreateListingScreen extends StatelessWidget {
  const CreateListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Postavi oglas')),
      body: const Center(child: Text('Postavi oglas')),
    );
  }
}