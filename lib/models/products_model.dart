// models/products_model.dart
class Products {
  final List<Product> products;

  Products({required this.products});

  factory Products.fromJson(Map<String, dynamic> json) {
    var list = json['products'] as List;
    List<Product> productsList = list.map((p) => Product.fromJson(p)).toList();

    return Products(products: productsList);
  }
}

class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final String thumbnail;
  final String category; // ← أضفنا هذا الحقل

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.thumbnail,
    required this.category, // ← أضفنا
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      thumbnail: json['thumbnail'],
      category:
          json['category'] ??
          'Others', // ← هنا ناخد الفئة من API أو نضع 'Others'
    );
  }
}
