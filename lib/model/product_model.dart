class Product {
  final String id;
  final String name;
  final double price;
  final int stock;
  final String unit;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    this.stock = 0,
    this.unit = 'pcs',
  });
}