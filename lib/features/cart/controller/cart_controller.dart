import 'package:get/get.dart';
import 'package:smart_cart/models/Product.dart';

class CartController extends GetxController {
  // قائمة المنتجات في العربة (Reactive)
  var cartItems = <Product>[].obs;

  // عدد المنتجات
  int get count => cartItems.length;

  // إجمالي السعر
  double get totalPrice => cartItems.fold(0, (sum, item) => sum + item.price);

  // إضافة منتج للعربة
  void addToCart(Product product) {
    cartItems.add(product);
    Get.snackbar(
      'Cart',
      '${product.title} added to cart',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(milliseconds: 1300),
    );
  }

  // إزالة منتج من العربة
  void removeFromCart(Product product) {
    cartItems.remove(product);
    Get.snackbar(
      'Cart',
      '${product.title} removed from cart',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  // مسح العربة بالكامل
  void clearCart() {
    cartItems.clear();
    Get.snackbar(
      'Cart',
      'Cart cleared',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }
}
