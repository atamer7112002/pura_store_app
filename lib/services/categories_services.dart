import 'package:store_app/helper/api.dart';
import 'package:store_app/models/get_all_products_model.dart';

class CategoriesServices {
  Future<List<ProductModel>> getAllCategories(String categoryName) async {
    List<dynamic> data = await Api().get(
      url: 'https://fakestoreapi.com/products/category/$categoryName',
    );

    return data.map((json) => ProductModel.fromJson(json)).toList();
  }
}
