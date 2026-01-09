import 'package:flutter/material.dart';

// Provider untuk mengelola autentikasi pengguna
class AuthProvider with ChangeNotifier {
  bool _loggedIn = false; // Status apakah pengguna sudah login
  bool get isLoggedIn => _loggedIn; // Getter untuk status login

  // Map sederhana untuk menyimpan username dan password (hanya untuk demo)
  final Map<String, String> _users = {
    'redus': 'redus123', // User default
  };

  // Fungsi untuk login
  Future<bool> login(String username, String password) async {
    // Mengecek apakah username ada dan password cocok
    if (_users[username] == password) {
      _loggedIn = true; // Set status login true
      notifyListeners(); // Beritahu widget yang mendengarkan untuk update
      return true; // Login berhasil
    }
    return false; // Login gagal
  }

  // Fungsi untuk register user baru
  Future<bool> register(String username, String password) async {
    // Jika username sudah ada, gagal
    if (_users.containsKey(username)) return false;
    _users[username] = password; // Tambah user baru
    return true; // Register berhasil
  }

  // Fungsi untuk logout
  void logout() {
    _loggedIn = false; // Set status login false
    notifyListeners(); // Update widget
  }
}
