import 'package:flutter/material.dart';
import 'package:flutter_application_8/models/Product_Model.dart';

class Cardwidget extends StatelessWidget {
  final Product product;
  const Cardwidget({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(product.imageUrl, width: 100, height: 100),
          SizedBox(height: 4),
          Text(product.name),
          SizedBox(height: 4),
          Text("${product.price.toString()} L.E"),
        ],
      ),
    );
  }
}
