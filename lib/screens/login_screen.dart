import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'register_screen.dart';

// Layar untuk login pengguna
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>(); // Kunci untuk validasi form
  final _userCtl = TextEditingController(); // Controller untuk input username
  final _passCtl = TextEditingController(); // Controller untuk input password
  bool _loading = false; // Status apakah sedang proses login

  @override
  void dispose() {
    _userCtl.dispose(); // Bersihkan controller
    _passCtl.dispose();
    super.dispose();
  }

  // Fungsi untuk submit form login
  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return; // Validasi form dulu
    setState(() => _loading = true); // Set loading true

    final auth = Provider.of<AuthProvider>(context, listen: false); // Ambil AuthProvider
    final ok = await auth.login( // Panggil fungsi login
      _userCtl.text.trim(), // Username tanpa spasi
      _passCtl.text, // Password
    );

    setState(() => _loading = false); // Set loading false

    // Tampilkan snackbar hasil login
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok ? 'Login berhasil' : 'Username atau password salah'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login — RE-DUS')), // App bar dengan judul
      body: Padding(
        padding: const EdgeInsets.all(16), // Padding di sekitar
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420), // Maksimal lebar 420
            child: Form(
              key: _formKey, // Form dengan kunci validasi
              child: ListView(
                shrinkWrap: true, // ListView yang menyesuaikan ukuran
                children: [
                  // Input field untuk username
                  TextFormField(
                    controller: _userCtl,
                    decoration: const InputDecoration(labelText: 'Username'),
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Masukkan username' : null, // Validasi wajib isi
                  ),
                  const SizedBox(height: 12), // Spasi
                  // Input field untuk password
                  TextFormField(
                    controller: _passCtl,
                    decoration: const InputDecoration(labelText: 'Password'),
                    obscureText: true, // Sembunyikan teks password
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Masukkan password' : null, // Validasi wajib isi
                  ),
                  const SizedBox(height: 20), // Spasi
                  // Tombol login
                  ElevatedButton(
                    onPressed: _loading ? null : _submit, // Disable jika loading
                    child: _loading
                        ? const CircularProgressIndicator() // Tampil loading indicator
                        : const Text('Login'), // Teks tombol
                  ),
                  // Tombol untuk ke halaman register
                  TextButton(
                    onPressed: () {
                      Navigator.push( // Navigasi ke RegisterScreen
                        context,
                        MaterialPageRoute(
                            builder: (_) => const RegisterScreen()),
                      );
                    },
                    child: const Text('Belum punya akun? Daftar'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
