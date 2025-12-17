import 'package:store_app/helper/api.dart';
import 'package:store_app/models/get_all_products_model.dart';

class AllProductsService {
  Future<List<ProductModel>> getAllProducts() async {
    List<dynamic> data = await Api().get(
      url: 'https://fakestoreapi.com/products',
    );

    return data.map((json) => ProductModel.fromJson(json)).toList();
  }
}
