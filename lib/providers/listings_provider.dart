import 'package:material_ui/material_ui.dart';
import '../models/listing.dart';
import '../services/listing_service.dart';

class ListingsProvider extends ChangeNotifier {
  final ListingService _service;

  ListingsProvider(this._service) {
    load();
  }

  List<Listing> _items = [];
  bool _loading = true;
  String? _error;

  List<Listing> get items => List.unmodifiable(_items);
  bool get loading => _loading;
  String? get error => _error;

  int get nextId =>
      _items.isEmpty ? 1 : _items.map((e) => e.id).reduce((a, b) => a > b ? a : b) + 1;

  Future<void> load() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _items = await _service.getListings();
    } catch (_) {
      _error = 'Greška pri učitavanju oglasa';
    }
    _loading = false;
    notifyListeners();
  }

  Future<void> addListing(Listing listing) async {
    final created = await _service.createListing(listing);
    _items = [created, ..._items];
    notifyListeners();
  }

  Future<void> removeListing(int id) async {
    await _service.deleteListing(id);
    _items = _items.where((e) => e.id != id).toList();
    notifyListeners();
  }
}