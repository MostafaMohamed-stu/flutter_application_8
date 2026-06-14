import 'package:dio/dio.dart';
import 'package:flutter_application_8/models/Product_Model.dart';

class ProductServices {
  static Dio dio = Dio();
  static Future getData() async {
    Response response = await dio.get(
      'https://iats.runasp.net/api/Product/GetProducts',
    );
    return ProductModel.formJson(response.data);
  }
}
