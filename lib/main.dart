import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import provider dan halaman yang baru
import 'providers/user_provider.dart';
import 'screens/login_page.dart'; // Halaman awal untuk Login

void main() {
  runApp(
    // 1. Menyediakan instance UserProvider ke seluruh widget tree
    ChangeNotifierProvider(
      create: (context) => UserProvider(),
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
      title: 'Flutter Provider Login Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // 2. Mengatur halaman awal ke LoginPage
      home: LoginPage(),
    );
  }
}