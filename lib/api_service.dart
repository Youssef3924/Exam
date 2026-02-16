import 'package:dio/dio.dart';
import 'package:exam/models/product.dart';
class ApiService {
   Dio dio = Dio();

  Future<List<Product>> getProducts() async {
    final response =
    await dio.get('https://www.jsonkeeper.com/b/QXODW');

    List data = response.data;

    return data.map((e) => Product.fromJson(e)).toList();
  }
}
