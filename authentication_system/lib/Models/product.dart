class Product {
  final int id;
  final String name;
  final String description;
  final double pirce;
  final String category;
  final String imageUrl;
  final String createdAt;
  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.pirce,
    required this.category,
    required this.imageUrl,
    required this.createdAt,
  });
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: (json["id"] as num).toInt(),
      name: json["name"] as String,
      description: json["description"] as String,
      pirce: (json["price"] as num).toDouble(),
      category: json["category"] as String,
      imageUrl: json["imageUrl"] as String,
      createdAt: json["createdAt"] as String,
    );
  }
}
