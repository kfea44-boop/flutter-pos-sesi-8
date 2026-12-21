import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/pages/cart.dart';
import 'package:flutter_application_1/pages/catalog.dart';
import 'package:flutter_application_1/pages/main.dart';
import 'package:flutter_application_1/providers/cart_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const PosKasirApp(),
    ),
  );
}

class PosKasirApp extends StatelessWidget {
  const PosKasirApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'POS Kasir',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const MainPage(),
      routes: {
        '/main': (_) => const MainPage(),
        '/catalog': (_) => const CatalogPage(),
        '/cart': (_) => const CartPage(),
      },
    );
  }
}