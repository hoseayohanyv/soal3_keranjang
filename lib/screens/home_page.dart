import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import 'login_page.dart'; // Import halaman Login untuk navigasi kembali

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Gunakan Consumer untuk mendengarkan perubahan state userName
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        final userName = userProvider.userName;
        
        return Scaffold(
          appBar: AppBar(title: const Text('Halaman Utama')),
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
                
                // Tombol Logout yang membersihkan state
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