import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Barang'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          // Consumer untuk menampilkan jumlah item cart di AppBar
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              return Padding(
                padding: const EdgeInsets.only(right: 20.0),
                child: Center(
                  // Jumlah cart tampil dan otomatis update
                  child: Text(
                    '🛒 Cart: ${cart.totalItems}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: availableProducts.length, // Mengambil list dari models/product.dart
        itemBuilder: (context, index) {
          final product = availableProducts[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              title: Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Harga: Rp ${product.price.toStringAsFixed(3)}'),
              trailing: ElevatedButton(
                // Tombol "Tambah ke Cart"
                onPressed: () {
                  // Panggil provider untuk menambahkan item ke cart (listen: false karena ini adalah action)
                  Provider.of<CartProvider>(context, listen: false).addItem(product);
                  
                  // Tampilkan konfirmasi
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${product.name} ditambahkan ke keranjang!')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Tambah'),
              ),
            ),
          );
        },
      ),
    );
  }
}