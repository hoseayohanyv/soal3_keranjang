// Lokasi file: lib/screens/home_page.dart (Versi Gabungan)

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import 'login_page.dart';
import 'product_list_screen.dart'; // PENTING: Import halaman Keranjang Belanja

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Gunakan Consumer untuk mendengarkan perubahan state userName
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        final userName = userProvider.userName;
        
        return Scaffold(
          appBar: AppBar(title: const Text('Dashboard Utama')),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // Tampilkan nama pengguna dari Provider
                Text(
                  'Selamat datang, ${userName ?? 'Tamu'}!',
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 50),
                
                // 1. Tombol Navigasi ke Keranjang Belanja (Tambahan Soal 3)
                ElevatedButton(
                  onPressed: () {
                    // Navigasi ke halaman daftar produk
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => const ProductListScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade600,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15)
                  ),
                  child: const Text('Lihat Daftar Barang 🛒', style: TextStyle(fontSize: 16)),
                ),
                
                const SizedBox(height: 20),
                
                // 2. Tombol Logout (Dari Soal 2)
                ElevatedButton(
                  onPressed: () {
                    // Panggil Provider untuk membersihkan state (Logout)
                    userProvider.logout();
                    
                    // Navigasi kembali ke halaman Login (membersihkan history navigasi)
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => LoginPage()),
                      (Route<dynamic> route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15)
                  ),
                  child: const Text('Logout', style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}