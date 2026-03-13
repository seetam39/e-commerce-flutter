class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String image;
  final int stock;
  final double ratings;
  final int numReviews;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    this.image = '',
    this.stock = 0,
    this.ratings = 0,
    this.numReviews = 0,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      category: json['category'] ?? 'other',
      image: json['image'] ?? '',
      stock: json['stock'] ?? 0,
      ratings: (json['ratings'] ?? 0).toDouble(),
      numReviews: json['numReviews'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'image': image,
      'stock': stock,
      'ratings': ratings,
      'numReviews': numReviews,
    };
  }

  bool get isInStock => stock > 0;
}
