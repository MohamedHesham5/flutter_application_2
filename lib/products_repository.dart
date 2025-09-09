class ProductsRepository {
  Future<List<Product>> fetchProducts() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      Product(
        id: 1,
        title: 'Product 1',
        description: 'Description 1',
        thumbnail: 'https://via.placeholder.com/150',
        price: 10,
      ),
      Product(
        id: 2,
        title: 'Product 2',
        description: 'Description 2',
        thumbnail: 'https://via.placeholder.com/150',
        price: 20,
      ),
      Product(
        id: 3,
        title: 'Product 3',
        description: 'Description 3',
        thumbnail: 'https://via.placeholder.com/150',
        price: 30,
      ),
    ];
  }
}

class Product {
  final int id;
  final String title;
  final String description;
  final String thumbnail;
  final double price;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnail,
    required this.price,
  });
}
