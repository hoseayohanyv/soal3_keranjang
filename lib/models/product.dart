// Lokasi file: lib/models/product.dart

class Product {
  final int id;
  final String name;
  final double price;

  const Product({required this.id, required this.name, required this.price});
}

// List statis barang yang tersedia untuk ditampilkan
const List<Product> availableProducts = [
  Product(id: 1, name: 'Kopi Instan', price: 15000.0),
  Product(id: 2, name: 'Gula 1kg', price: 13500.0),
  Product(id: 3, name: 'Susu UHT', price: 17000.0),
  Product(id: 4, name: 'Roti Tawar', price: 10500.0),
];