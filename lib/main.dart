import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app.dart';

// Fungsi utama yang dijalankan pertama kali saat aplikasi dimulai
Future<void> main() async {
  // Memastikan binding widget Flutter sudah siap sebelum inisialisasi lainnya
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi koneksi ke Supabase (database online) dengan URL dan kunci anonim
  await Supabase.initialize(
    url: 'URL_SUPABASE_ANDA',
    anonKey: 'KEY_PUBLIC_SUPABASE',
  );

  // Menjalankan aplikasi utama
  runApp(const ReDusApp());
}
