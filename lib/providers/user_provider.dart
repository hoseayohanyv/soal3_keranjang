import 'package:flutter/foundation.dart';

class UserProvider extends ChangeNotifier {
  String? _userName;

  String? get userName => _userName;
  
  // Fungsi untuk simulasi Login dan menyimpan state
  void login(String username) {
    _userName = username;
    // PENTING: Memberi tahu semua widget yang mendengarkan bahwa state telah berubah
    notifyListeners();
  }

  // Fungsi untuk Logout dan membersihkan state
  void logout() {
    _userName = null;
    // PENTING: Membersihkan state dan memberitahu widget untuk update
    notifyListeners();
  }
}