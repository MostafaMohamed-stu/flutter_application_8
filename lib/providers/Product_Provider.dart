import 'package:flutter/material.dart';
import 'package:flutter_application_8/models/Product_Model.dart';
import 'package:flutter_application_8/services/Product_Services.dart';

class ProductProvider extends ChangeNotifier {
  ProductModel? productModel;
  Future<void> getData() async {
    productModel = await ProductServices.getData();
    notifyListeners();
  }
}
