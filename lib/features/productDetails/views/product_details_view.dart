import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_cart/features/cart/controller/cart_controller.dart';
import 'package:smart_cart/features/favorites/controller/favorite_controller.dart';
import 'package:smart_cart/models/Product.dart';

class ProductDetailsView extends StatelessWidget {
  final Product product;

  ProductDetailsView({super.key, required this.product});

  final CartController cartController = Get.find<CartController>();
  final FavoriteController favoriteController = Get.put(FavoriteController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(product.title),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Obx(() {
            final isFav = favoriteController.isFavorite(product);
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? Colors.red : Colors.grey.shade900,
                  size: 30,
                ),
                onPressed: () => favoriteController.toggleFavorite(product),
              ),
            );
          }),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 26),

              Container(
                height: 300,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                ),
                child:
                    product.images.isNotEmpty
                        ? Image.network(product.images[0], fit: BoxFit.cover)
                        : const Icon(
                          Icons.image,
                          size: 50,
                          color: Colors.white70,
                        ),
              ),
              const SizedBox(height: 16),

              Text(
                product.title,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              Text(product.description, style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 16),

              Text(
                '\$${product.price.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 22, color: Colors.red),
              ),
              const SizedBox(height: 16),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Row(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber),
                        const SizedBox(width: 8),
                        Text(
                          product.rating.toString(),
                          style: const TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Text(
                      'Stock: ${product.stock}',
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              SizedBox(
                width: 300,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    cartController.addToCart(product);
                  },
                  child: const Text(
                    'Add to Cart',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              const Text(
                'More Images',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
