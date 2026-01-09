import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:re_dus_app/pages/profile_page.dart';

// Pages
import '../pages/requests_page.dart';
import '../pages/add_request_page.dart';
import '../pages/stats_page.dart';

// Provider
import '../providers/auth_provider.dart';

// Layar utama setelah login, dengan bottom navigation
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0; // Index halaman yang aktif

  late final List<Widget> _pages; // List halaman

  @override
  void initState() {
    super.initState();

    // Inisialisasi list halaman, dengan callback untuk navigasi ke Add page
    _pages = [
      RequestsPage(onGoToAdd: () => setState(() => _index = 1)), // Requests page dengan callback
      const AddRequestPage(), // Halaman tambah request
      const StatsPage(), // Halaman statistik
      const ProfilePage(), // Halaman profil
    ];
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context, listen: false); // Ambil AuthProvider

    return Scaffold(
      appBar: AppBar(
        title: const Text('RE-DUS — Waste Collection'), // Judul app bar
        centerTitle: true, // Tengahkan judul
        actions: [
          IconButton(
            tooltip: 'Logout', // Tooltip untuk tombol
            onPressed: () => auth.logout(), // Fungsi logout
            icon: const Icon(Icons.logout), // Icon logout
          )
        ],
      ),
      body: _pages[_index], // Tampilkan halaman berdasarkan index
      bottomNavigationBar: Theme( // Tema khusus untuk bottom nav
        data: Theme.of(context).copyWith(
          canvasColor: Colors.green.shade100, // Warna background
          primaryColor: Colors.green, // Warna utama
          textTheme: const TextTheme(bodySmall: TextStyle(color: Colors.black)), // Warna teks
        ),
        child: BottomNavigationBar(
          currentIndex: _index, // Index aktif
          onTap: (i) => setState(() => _index = i), // Ubah index saat tap
          selectedItemColor: Colors.green.shade800, // Warna item terpilih
          unselectedItemColor: Colors.green.shade400, // Warna item tidak terpilih
          type: BottomNavigationBarType.fixed, // Tipe fixed
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Requests'), // Item Requests
            BottomNavigationBarItem(icon: Icon(Icons.add_box), label: 'Add'), // Item Add
            BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Stats'), // Item Stats
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'), // Item Profile
          ],
        ),
      ),
    );
  }
}
