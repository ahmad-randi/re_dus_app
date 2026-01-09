import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/waste_provider.dart';
import '../models/user_profile.dart';

// Halaman profil pengguna
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final wasteProv = Provider.of<WasteProvider>(context); // Ambil WasteProvider
    final stats = wasteProv.getStats(); // Ambil statistik
    final totalActions = stats['total'] as int; // Total aksi
    final totalKg = stats['totalKg'] as double; // Total kg

    // Data profil dummy
    final user = UserProfile(
        name: "Firman Pangalla", email: "firman@example.com", location: "Jakarta, Indonesia");

    // Hitung hari unik dari requests
    final uniqueDays =
        wasteProv.requests.map((e) => "${e.createdAt.day}-${e.createdAt.month}-${e.createdAt.year}").toSet().length;

    // Hitung progress (total/50 * 100)
    final progressPercent = (totalActions / 50).clamp(0, 1) * 100;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16), // Padding
        child: ListView(children: [
          Center(
            child: Column(children: [
              CircleAvatar(radius: 45, backgroundImage: NetworkImage(user.avatar)), // Avatar
              const SizedBox(height: 12), // Spasi
              Text(user.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), // Nama
              Text(user.email), // Email
              Text("📍 ${user.location}"), // Lokasi
            ]),
          ),
          const SizedBox(height: 25), // Spasi
          const Text("Statistik SDG Kamu", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), // Judul statistik
          const SizedBox(height: 10), // Spasi
          Card( // Card statistik
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), // Bentuk rounded
            child: Padding(
              padding: const EdgeInsets.all(16), // Padding dalam card
              child: Column(children: [
                statRow("Total aksi selesai:", "$totalActions kali"), // Baris total aksi
                statRow("Total berat sampah:", "${totalKg.toStringAsFixed(1)} kg"), // Baris total kg
                statRow("Persentase progres:", "${progressPercent.toStringAsFixed(0)}%"), // Baris progress
                statRow("Streak aktif:", "$uniqueDays hari"), // Baris streak
              ]),
            ),
          ),
          const SizedBox(height: 25), // Spasi
          const Text("Riwayat Aksi", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), // Judul riwayat
          const SizedBox(height: 10), // Spasi
          ...wasteProv.requests.take(10).map((e) => ListTile( // Map 10 request terbaru ke ListTile
                leading: const Icon(Icons.history), // Icon history
                title: Text("${e.type} - ${e.weightKg}kg"), // Judul dengan jenis dan berat
                subtitle: Text("${_formatDate(e.createdAt)}"), // Subtitle tanggal
                trailing: Icon( // Icon trailing
                  e.collected ? Icons.check_circle : Icons.radio_button_unchecked, // Icon berdasarkan collected
                  color: Colors.green, // Warna hijau
                ),
              )),
        ]),
      ),
    );
  }

  // Widget untuk baris statistik
  Widget statRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4), // Padding vertikal
      child: Row(
        children: [Text(label), const Spacer(), Text(value, style: const TextStyle(fontWeight: FontWeight.bold))], // Label, spacer, value bold
      ),
    );
  }

  // Fungsi format tanggal
  static String _formatDate(DateTime d) {
    return "${d.day}/${d.month}/${d.year}"; // Format dd/mm/yyyy
  }
}
