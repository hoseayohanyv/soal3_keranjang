import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import provider dan halaman yang baru
import 'providers/user_provider.dart';
import 'providers/cart_provider.dart'; // Import CartProvider
import 'screens/login_page.dart';

void main() {
  runApp(
    // Menggunakan MultiProvider untuk menyediakan UserProvider dan CartProvider
    MultiProvider(
      providers: [
        // 1. Menyediakan UserProvider (Untuk Login/Logout)
        ChangeNotifierProvider(create: (context) => UserProvider()),
        
        // 2. Menyediakan CartProvider (Untuk Keranjang Belanja)
        ChangeNotifierProvider(create: (context) => CartProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

// MyApp: Widget utama aplikasi
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Provider Demo Gabungan (Login & Cart)',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Mengatur halaman awal ke LoginPage
      home: LoginPage(),
    );
  }
}