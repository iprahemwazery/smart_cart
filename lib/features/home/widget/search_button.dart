import 'package:flutter/material.dart';
import 'package:smart_cart/core/network/api_service.dart';
import 'package:smart_cart/models/Product.dart';

class SearchButton extends StatelessWidget {
  final Function(List<Product>) onResults;

  const SearchButton({super.key, required this.onResults});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.search, size: 30),
      onPressed: () {
        showSearch(
          context: context,
          delegate: _SmartSearchDelegate(onResults: onResults),
        );
      },
    );
  }
}

class _SmartSearchDelegate extends SearchDelegate<String> {
  final Function(List<Product>) onResults;
  final ApiService _apiService = ApiService();

  _SmartSearchDelegate({required this.onResults});

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
            onResults([]);
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  // اقتراحات مباشرة أثناء الكتابة
  @override
  Widget buildSuggestions(BuildContext context) {
    return FutureBuilder<List<Product>>(
      future: _searchProducts(query),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox();
        final products = snapshot.data!;
        onResults(products); // تحديث الصفحة الرئيسية مباشرة

        return ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return ListTile(
              title: Text(product.title),
              onTap: () {
                query = product.title;
                showResults(context);
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return buildSuggestions(context); // النتائج نفس الاقتراحات
  }

  Future<List<Product>> _searchProducts(String query) async {
    try {
      final response = await _apiService.get('/products');
      final allProducts =
          (response as List).map((e) => Product.fromJson(e)).toList();

      if (query.isEmpty) return allProducts;

      return allProducts
          .where((p) => p.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    } catch (e) {
      print('Search error: $e');
      return [];
    }
  }
}
