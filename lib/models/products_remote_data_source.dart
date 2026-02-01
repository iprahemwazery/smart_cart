import 'package:smart_cart/core/network/api_service.dart';
import 'package:smart_cart/models/Product.dart';
import '../models/products_response.dart';

class ProductsRemoteDataSource {
  final ApiService apiService;

  ProductsRemoteDataSource(this.apiService);

  Future<List<Product>> getProducts() async {
    final response = await apiService.get('/products');

    final data = ProductsResponse.fromJson(response);
    return data.products;
  }
}
