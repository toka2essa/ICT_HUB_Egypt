import 'package:flutter/material.dart';
import 'package:icthub_task4/Api/products_model.dart';
import 'package:icthub_task4/widget/error_view.dart';
import '../Api/repo.dart';
import '../widget/products_card.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  static const Color primaryColor = Color(0xFF003D3E);

  // تم تعديل الرابط هنا ليكون الـ Base فقط
  final ProductsRepository _repository = ProductsRepository(
    baseUrl: 'https://accessories-eshop.runasp.net/api',
  );

  late Future<products_model> _productsFuture;

  @override
  void initState() {
    super.initState();
    _productsFuture = _repository.getProducts(page: 1, pageSize: 20);
  }

  Future<void> _refreshProducts() async {
    setState(() {
      _productsFuture = _repository.getProducts(page: 1, pageSize: 20);
    });

    await _productsFuture;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F7),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Products',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: primaryColor,
        elevation: 0,
      ),
      body: FutureBuilder<products_model>(
        future: _productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: primaryColor),
            );
          }

          if (snapshot.hasError) {
            return ErrorView(
              onRetry: _refreshProducts,
              message: snapshot.error.toString(),
            );
          }

          final products = snapshot.data?.items ?? [];

          if (products.isEmpty) {
            return RefreshIndicator(
              color: primaryColor,
              onRefresh: _refreshProducts,
              child: const Center(
                child: Text('No products available.'),
              ),
            );
          }

          return RefreshIndicator(
            color: primaryColor,
            onRefresh: _refreshProducts,
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.58,
              ),
              itemBuilder: (context, index) {
                return ProductCard(product: products[index]);
              },
            ),
          );
        },
      ),
    );
  }
}
