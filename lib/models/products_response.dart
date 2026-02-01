import 'package:smart_cart/models/Product.dart';

class ProductsResponse {
  final List<Product> products;

  ProductsResponse({required this.products});

  factory ProductsResponse.fromJson(Map<String, dynamic> json) {
    return ProductsResponse(
      products:
          (json['products'] as List).map((e) => Product.fromJson(e)).toList(),
    );
  }
}
