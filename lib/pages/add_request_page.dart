import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/waste_provider.dart';
import '../models/waste_request.dart';

// Halaman untuk menambah permintaan penjemputan sampah
class AddRequestPage extends StatefulWidget {
  const AddRequestPage({super.key});

  @override
  State<AddRequestPage> createState() => _AddRequestPageState();
}

class _AddRequestPageState extends State<AddRequestPage> {
  final _formKey = GlobalKey<FormState>(); // Kunci form untuk validasi
  final _nameCtl = TextEditingController(); // Controller nama
  final _phoneCtl = TextEditingController(); // Controller telepon
  final _addressCtl = TextEditingController(); // Controller alamat
  final _weightCtl = TextEditingController(); // Controller berat
  String _type = 'Plastik'; // Jenis sampah default
  bool _submitting = false; // Status submitting

  @override
  void dispose() {
    _nameCtl.dispose(); // Bersihkan controller
    _phoneCtl.dispose();
    _addressCtl.dispose();
    _weightCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0), // Padding
      child: Form(
        key: _formKey, // Form dengan kunci
        child: ListView(children: [
          const Text('Tambah Permintaan Penjemputan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), // Judul
          const SizedBox(height: 12), // Spasi
          // Input nama
          TextFormField(
            controller: _nameCtl,
            decoration: const InputDecoration(labelText: 'Nama'),
            validator: (v) => (v == null || v.trim().isEmpty) ? 'Nama wajib diisi' : null, // Validasi
          ),
          const SizedBox(height: 10),
          // Input telepon
          TextFormField(
            controller: _phoneCtl,
            decoration: const InputDecoration(labelText: 'Telepon'),
            keyboardType: TextInputType.phone, // Keyboard telepon
            validator: (v) => (v == null || v.trim().isEmpty) ? 'Telepon wajib diisi' : null,
          ),
          const SizedBox(height: 10),
          // Dropdown jenis sampah
          DropdownButtonFormField<String>(
            value: _type, // Nilai terpilih
            items: const [
              DropdownMenuItem(value: 'Plastik', child: Text('Plastik')),
              DropdownMenuItem(value: 'Kertas', child: Text('Kertas')),
              DropdownMenuItem(value: 'Logam', child: Text('Logam')),
              DropdownMenuItem(value: 'Organik', child: Text('Organik')),
            ],
            onChanged: (v) => setState(() => _type = v ?? 'Plastik'), // Ubah jenis
            decoration: const InputDecoration(labelText: 'Jenis Sampah'),
          ),
          const SizedBox(height: 10),
          // Input berat
          TextFormField(
            controller: _weightCtl,
            decoration: const InputDecoration(labelText: 'Berat (kg)'),
            keyboardType: const TextInputType.numberWithOptions(decimal: true), // Keyboard angka desimal
            validator: (v) {
              if (v == null || v.trim().isEmpty) return 'Berat wajib diisi';
              final parsed = double.tryParse(v.replaceAll(',', '.')); // Parse dengan titik
              if (parsed == null || parsed <= 0) return 'Masukkan berat valid';
              return null;
            },
          ),
          const SizedBox(height: 10),
          // Input alamat
          TextFormField(
            controller: _addressCtl,
            decoration: const InputDecoration(labelText: 'Alamat / Catatan Lokasi'),
            maxLines: 2, // Maksimal 2 baris
            validator: (v) => (v == null || v.trim().isEmpty) ? 'Alamat wajib diisi' : null,
          ),
          const SizedBox(height: 16),
          // Tombol kirim
          ElevatedButton.icon(
            icon: _submitting ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.save), // Icon loading atau save
            label: const Text('Kirim Permintaan'),
            onPressed: _submitting ? null : _submit, // Disable jika submitting
          )
        ]),
      ),
    );
  }

  // Fungsi submit form
  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return; // Validasi form
    setState(() => _submitting = true); // Set submitting true
    final prov = Provider.of<WasteProvider>(context, listen: false); // Ambil provider

    // Buat objek WasteRequest
    final r = WasteRequest(
      id: DateTime.now().millisecondsSinceEpoch.toString(), // ID unik dari timestamp
      name: _nameCtl.text.trim(),
      phone: _phoneCtl.text.trim(),
      type: _type,
      weightKg: double.parse(_weightCtl.text.replaceAll(',', '.')), // Parse berat
      address: _addressCtl.text.trim(),
    );

    try {
      await prov.addRequest(r); // Tambah request
      // Tampil snackbar sukses
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Permintaan dikirim')));
      // Clear form
      _nameCtl.clear();
      _phoneCtl.clear();
      _weightCtl.clear();
      _addressCtl.clear();
    } catch (e) {
      // Tampil snackbar error
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal mengirim: $e')));
    } finally {
      setState(() => _submitting = false); // Set submitting false
    }
  }
}
