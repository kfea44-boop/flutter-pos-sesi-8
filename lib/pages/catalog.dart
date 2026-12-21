import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/model/product_model.dart';
import 'package:flutter_application_1/pages/card_product.dart';
import 'package:flutter_application_1/pages/cart.dart';
import 'package:flutter_application_1/providers/cart_provider.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  static const List<Product> _products = [
    Product(id: 'p1', name: 'Kopi Susu Gula Aren', price: 18000, stock: 25, unit: 'cup'),
    Product(id: 'p2', name: 'Roti Bakar Coklat', price: 15000, stock: 15, unit: 'porsi'),
    Product(id: 'p3', name: 'Air Mineral 600ml', price: 5000, stock: 40, unit: 'botol'),
    Product(id: 'p4', name: 'Nasi Goreng Spesial', price: 25000, stock: 12, unit: 'porsi'),
  ];

  @override
  Widget build(BuildContext context) {
    final totalItems = context.watch<CartProvider>().totalItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Kasir'),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                tooltip: 'Buka keranjang',
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartPage()),
                  );
                },
              ),
              if (totalItems > 0)
                Positioned(
                  right: 6,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '$totalItems',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.78,
        ),
        itemBuilder: (context, index) {
          return ProductCard(product: _products[index]);
        },
      ),
    );
  }
}