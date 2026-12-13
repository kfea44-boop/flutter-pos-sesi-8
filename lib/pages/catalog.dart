import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/model/product_model.dart';
import 'package:flutter_application_1/providers/cart_provider.dart';
import 'package:flutter_application_1/pages/card_product.dart';
import 'package:flutter_application_1/pages/cart.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  String _query = '';

  // Data produk dummy (statis)
  static const List<Product> _products = [
    Product(id: '1', name: 'Buah Anggur', price: 5000, stock: 50, unit: 'kg'),
    Product(id: '2', name: 'Buah Rambutan', price: 15000, stock: 30, unit: 'kg'),
    Product(id: '3', name: 'Buah Apel', price: 12000, stock: 40, unit: 'kg'),
    Product(id: '4', name: 'Buah Jeruk', price: 9000, stock: 25, unit: 'kg'),
    Product(id: '5', name: 'Buah Mangga', price: 18000, stock: 20, unit: 'kg'),
    Product(id: '6', name: 'Buah Pisang', price: 8000, stock: 60, unit: 'sisir'),
  ];

  @override
  Widget build(BuildContext context) {
    // watch: UI bergantung pada data keranjang (badge ikut berubah)
    final cart = context.watch<CartProvider>();

    final filtered = _products
        .where((p) => p.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Katalog Produk')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // Search bar
            TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: const InputDecoration(
                hintText: 'Cari nama barang',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const SizedBox(height: 12),
            // Grid produk
            Expanded(
              child: filtered.isEmpty
                  ? const Center(child: Text('Produk tidak ditemukan'))
                  : GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.75,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        return ProductCard(product: filtered[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
      // Badge keranjang di Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CartPage()),
          );
        },
        child: Badge(
          label: Text('${cart.items.length}'),
          isLabelVisible: cart.items.isNotEmpty,
          child: const Icon(Icons.shopping_cart),
        ),
      ),
    );
  }
}