import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/waste_provider.dart';
import '../widgets/request_card.dart';

// Halaman untuk menampilkan daftar permintaan sampah
class RequestsPage extends StatelessWidget {
  final VoidCallback? onGoToAdd; // Callback untuk navigasi ke halaman add
  const RequestsPage({super.key, this.onGoToAdd});

  @override
  Widget build(BuildContext context) {
    return Consumer<WasteProvider>(builder: (context, prov, _) { // Mendengarkan WasteProvider
      if (prov.loading) { // Jika sedang loading
        return const Center(child: CircularProgressIndicator()); // Tampil loading
      }

      final requests = prov.requests; // Ambil list requests
      if (requests.isEmpty) { // Jika kosong
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min, // Ukuran minimum
            children: [
              const Text('Belum ada permintaan penjemputan.'), // Pesan kosong
              const SizedBox(height: 12), // Spasi
              ElevatedButton.icon( // Tombol tambah
                onPressed: onGoToAdd, // Panggil callback
                icon: const Icon(Icons.add), // Icon add
                label: const Text('Tambah Permintaan'), // Label
              )
            ],
          ),
        );
      }

      // Jika ada data, tampil ListView dengan RefreshIndicator
      return RefreshIndicator(
        onRefresh: prov.fetchRequests, // Fungsi refresh
        child: ListView.builder(
          padding: const EdgeInsets.all(12), // Padding
          itemCount: requests.length, // Jumlah item
          itemBuilder: (context, i) { // Builder untuk setiap item
            final r = requests[i]; // Ambil request
            return RequestCard(request: r); // Tampil RequestCard
          },
        ),
      );
    });
  }
}
