import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/listing.dart';
import '../providers/auth_provider.dart';
import '../providers/listings_provider.dart';
import '../services/listing_service.dart';
import '../theme/app_theme.dart';

class CreateListingScreen extends StatefulWidget {
  const CreateListingScreen({super.key});

  @override
  State<CreateListingScreen> createState() => _CreateListingScreenState();
}

class _CreateListingScreenState extends State<CreateListingScreen> {
  static const _conditions = [
    'Kao novo',
    'Odlično stanje',
    'Dobro stanje',
    'Korišćeno',
  ];

  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _price = TextEditingController();
  final _city = TextEditingController();
  final _description = TextEditingController();
  String? _category;
  String? _condition;
  bool _saving = false;
  int _resetCount = 0;

  @override
  void dispose() {
    _title.dispose();
    _price.dispose();
    _city.dispose();
    _description.dispose();
    super.dispose();
  }

  InputDecoration _decoration(String label) => InputDecoration(
        labelText: label,
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      );

  String? _required(String? value) =>
      (value == null || value.trim().isEmpty) ? 'Obavezno polje' : null;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final provider = context.read<ListingsProvider>();
    final seller = context.read<AuthProvider>().user!.name;
    final listing = Listing(
      id: provider.nextId,
      title: _title.text.trim(),
      price: double.parse(_price.text.trim()),
      category: _category!,
      condition: _condition!,
      description: _description.text.trim(),
      city: _city.text.trim(),
      sellerName: seller,
    );
    await provider.addListing(listing);

    if (!mounted) return;
    _formKey.currentState!.reset();
    _title.clear();
    _price.clear();
    _city.clear();
    _description.clear();
    setState(() {
      _category = null;
      _condition = null;
      _saving = false;
      _resetCount++;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Oglas je objavljen, vidi ga na Početnoj')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Postavi oglas')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _title,
              decoration: _decoration('Naziv'),
              validator: _required,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _price,
              decoration: _decoration('Cena (RSD)'),
              keyboardType: TextInputType.number,
              validator: (v) {
                final n = double.tryParse((v ?? '').trim());
                if (n == null || n <= 0) return 'Unesi ispravnu cenu';
                return null;
              },
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              key: ValueKey('category$_resetCount'),
              initialValue: _category,
              decoration: _decoration('Kategorija'),
              dropdownColor: AppColors.surface,
              items: [
                for (final c in ListingService.categories)
                  DropdownMenuItem(value: c, child: Text(c)),
              ],
              onChanged: (v) => _category = v,
              validator: (v) => v == null ? 'Izaberi kategoriju' : null,
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              key: ValueKey('condition$_resetCount'),
              initialValue: _condition,
              decoration: _decoration('Stanje'),
              dropdownColor: AppColors.surface,
              items: [
                for (final c in _conditions)
                  DropdownMenuItem(value: c, child: Text(c)),
              ],
              onChanged: (v) => _condition = v,
              validator: (v) => v == null ? 'Izaberi stanje' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _city,
              decoration: _decoration('Grad'),
              validator: _required,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _description,
              decoration: _decoration('Opis'),
              maxLines: 4,
              validator: _required,
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _saving ? null : _submit,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              child: _saving
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Objavi oglas'),
            ),
          ],
        ),
      ),
    );
  }
}