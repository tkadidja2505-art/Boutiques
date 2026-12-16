class Product {
  final int id;
  final String title;
  final double price;
  final String category;
  final String image;
  final double rate;
  final String description;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.image,
    required this.rate,
    this.description = '',
  });

  factory Product.fromJson(Map<String, dynamic> j) {
    final rating = j['rating'] as Map<String, dynamic>?;

    return Product(
      id: j['id'] as int,
      title: j['title'] as String,
      price: (j['price'] as num).toDouble(),
      category: j['category'] as String,
      image: j['image'] as String,
      rate: (rating?['rate'] as num?)?.toDouble() ?? 0,
      description: (j['description'] as String?) ?? '',
    );
  }

  /// Prix affiché avec deux décimales, ex. « 22.30 $ ».
  String get prixFormate => '${price.toStringAsFixed(2)} \$';
}
