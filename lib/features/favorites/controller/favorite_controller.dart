import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:smart_cart/models/Product.dart';

class FavoriteController extends GetxController {
  var favoriteItems = <Product>[].obs;
  final storage = GetStorage();
  final cacheKey = 'favorite_products';

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  void loadFavorites() {
    final data = storage.read(cacheKey);
    if (data != null) {
      favoriteItems.assignAll(
        (data as List).map((e) => Product.fromJson(e)).toList(),
      );
    }
  }

  void toggleFavorite(Product product) {
    if (isFavorite(product)) {
      favoriteItems.removeWhere((p) => p.id == product.id);
    } else {
      favoriteItems.add(product);
    }
    saveFavorites();
  }

  void removeFromFavorites(Product product) {
    favoriteItems.removeWhere((p) => p.id == product.id);
    saveFavorites();
  }

  bool isFavorite(Product product) {
    return favoriteItems.any((p) => p.id == product.id);
  }

  void saveFavorites() {
    storage.write(cacheKey, favoriteItems.map((e) => e.toJson()).toList());
  }
}
