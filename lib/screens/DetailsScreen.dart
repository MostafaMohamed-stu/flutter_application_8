import 'package:flutter/material.dart';
import 'package:flutter_application_8/models/Product_Model.dart';

class DetailsScreen extends StatelessWidget {
  final Product product;
  const DetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Products", style: TextStyle(color: Colors.green)),
        centerTitle: true,
      ),
      body: Center(
        child: SizedBox(
          width: 350,
          child: Card(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(product.imageUrl),
                SizedBox(height: 20),
                Text(product.name),
                SizedBox(height: 20),
                Text(product.description, textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
