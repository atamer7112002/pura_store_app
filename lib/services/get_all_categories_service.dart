import 'package:store_app/helper/api.dart';

class AllCategoriesService {
  Future<List<String>> getAllCategories() async {
    List<dynamic> data = await Api().get(
      url: 'https://fakestoreapi.com/products/categories',
    );

    return data.map((json) => json.toString()).toList();
  }
}
