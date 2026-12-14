import '../models/listing.dart';
import 'mock_data.dart';

class ListingService {
  static const categories = [
    'Telefoni',
    'Slušalice',
    'Patike',
    'Lopte',
    'Laptopovi',
    'Satovi',
  ];

  final List<Listing> _store = List.of(mockListings);

  Future<List<Listing>> getListings() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return List.of(_store);
  }

  Future<Listing> createListing(Listing listing) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _store.insert(0, listing);
    return listing;
  }

  Future<void> deleteListing(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _store.removeWhere((l) => l.id == id);
  }
}