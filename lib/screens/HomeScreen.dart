import 'package:flutter/material.dart';
import 'package:flutter_application_8/providers/Product_Provider.dart';
import 'package:flutter_application_8/screens/DetailsScreen.dart';
import 'package:flutter_application_8/widgets/CardWidget.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Products", style: TextStyle(color: Colors.green)),
        centerTitle: true,
      ),
      body: Consumer<ProductProvider>(
        builder: (context, value, child) {
          var products = value.productModel?.products;
          if (products == null) {
            value.getData();
            return Center(child: CircularProgressIndicator());
          } else {
            return GridView.builder(
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),

              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          DetailsScreen(product: products[index]),
                    ),
                  ),
                  child: Cardwidget(product: products[index]),
                );
              },
            );
          }
        },
      ),
    );
  }
}
