import 'package:get/get.dart';
import 'package:smart_cart/core/network/api_service.dart';
import 'package:smart_cart/models/Product.dart';
import 'package:smart_cart/models/products_response.dart';

class HomeController extends GetxController {
  var products = <Product>[].obs;
  var filteredProducts = <Product>[].obs;
  var isLoading = true.obs;

  var categories =
      <String>['All', 'Electronics', 'Clothes', 'Shoes', 'Accessories'].obs;

  var selectedCategory = 'All'.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    isLoading.value = true;
    final api = ApiService();
    final response = await api.get('/products');
    final data = ProductsResponse.fromJson(response);
    products.value = data.products;
    filterProducts();
    isLoading.value = false;
  }

  void filterProducts() {
    if (selectedCategory.value == 'All') {
      filteredProducts.value = products;
    } else {
      filteredProducts.value =
          products
              .where(
                (p) =>
                    p.category.toLowerCase() ==
                    selectedCategory.value.toLowerCase(),
              )
              .toList();
    }
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
    filterProducts();
  }

  Future<void> refreshProducts() async {
    await fetchProducts();
  }
}
