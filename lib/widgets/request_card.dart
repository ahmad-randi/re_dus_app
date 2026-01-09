import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/waste_request.dart';
import '../providers/waste_provider.dart';

// Widget untuk menampilkan kartu permintaan sampah
class RequestCard extends StatelessWidget {
  final WasteRequest request; // Data request yang akan ditampilkan
  const RequestCard({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<WasteProvider>(context, listen: false); // Ambil WasteProvider

    return Card( // Card utama
      margin: const EdgeInsets.symmetric(vertical: 8), // Margin vertikal
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), // Bentuk rounded
      child: Padding(
        padding: const EdgeInsets.all(12), // Padding dalam card
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(request.type.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold)), // Jenis sampah uppercase
            Text('${request.weightKg} kg') // Berat
          ]),
          const SizedBox(height: 8), // Spasi
          Text('${request.name} • ${request.phone}'), // Nama dan telepon
          const SizedBox(height: 6), // Spasi
          Text(request.address), // Alamat
          const SizedBox(height: 8), // Spasi
          Row(children: [
            Text('Dibuat: ${_formatDate(request.createdAt)}'), // Tanggal dibuat
            const Spacer(), // Spacer
            TextButton.icon( // Tombol toggle collected
              onPressed: () => prov.toggleCollected(request.id), // Panggil toggle
              icon: Icon(request.collected ? Icons.check_box : Icons.check_box_outline_blank), // Icon berdasarkan status
              label: Text(request.collected ? 'Collected' : 'Mark Collected'), // Label
            ),
            IconButton( // Tombol delete
              onPressed: () => _showRemove(context, prov, request.id), // Panggil show dialog
              icon: const Icon(Icons.delete, color: Colors.redAccent), // Icon delete merah
            )
          ])
        ]),
      ),
    );
  }

  // Fungsi format tanggal
  String _formatDate(DateTime d) {
    return '${d.day}/${d.month}/${d.year} ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}'; // Format dd/mm/yyyy hh:mm
  }

  // Fungsi untuk menampilkan dialog konfirmasi hapus
  void _showRemove(BuildContext context, WasteProvider prov, String id) async {
    final ok = await showDialog<bool>( // Tampil dialog
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Hapus permintaan'), // Judul
        content: const Text('Yakin ingin menghapus permintaan ini?'), // Konten
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Batal')), // Tombol batal
          TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('Hapus')), // Tombol hapus
        ],
      ),
    );
    if (ok == true) await prov.removeRequest(id); // Jika ok, hapus
  }
}
