import 'package:material_ui/material_ui.dart';
import '../models/listing.dart';

class FavoritesProvider extends ChangeNotifier {
  final List<Listing> _items = [];

  List<Listing> get items => List.unmodifiable(_items);

  bool isFavorite(Listing listing) => _items.any((e) => e.id == listing.id);

  void toggle(Listing listing) {
    if (isFavorite(listing)) {
      _items.removeWhere((e) => e.id == listing.id);
    } else {
      _items.add(listing);
    }
    notifyListeners();
  }

  void removeById(int id) {
    _items.removeWhere((e) => e.id == id);
    notifyListeners();
  }
}