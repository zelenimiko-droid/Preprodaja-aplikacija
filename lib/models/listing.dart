class Listing {
  final int id;
  final String title;
  final double price;
  final String category;
  final String condition;
  final String description;
  final String city;
  final String sellerName;
  final String? imageUrl;

  const Listing({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.condition,
    required this.description,
    required this.city,
    required this.sellerName,
    this.imageUrl,
  });

  factory Listing.fromJson(Map<String, dynamic> json) => Listing(
        id: json['id'] as int,
        title: json['title'] as String,
        price: (json['price'] as num).toDouble(),
        category: json['category'] as String,
        condition: json['condition'] as String,
        description: json['description'] as String,
        city: json['city'] as String,
        sellerName: json['sellerName'] as String,
        imageUrl: json['imageUrl'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'price': price,
        'category': category,
        'condition': condition,
        'description': description,
        'city': city,
        'sellerName': sellerName,
        'imageUrl': imageUrl,
      };
}