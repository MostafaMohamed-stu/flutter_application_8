class Product {
  final String name;
  final String imageUrl;
  final dynamic price;
  final String description;

  Product({
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.description,
  });
}

class ProductModel {
  final List<Product> products;

  ProductModel({required this.products});

  factory ProductModel.formJson(Map<String, dynamic> json) {
    List<Product> temp = json['response'].map<Product>((list) {
      return Product(
        name: list['name'],
        imageUrl: list['imageUrl'],
        price: list['price'],
        description: list['description'],
      );
    }).toList();

    return ProductModel(products: temp);
  }
}
