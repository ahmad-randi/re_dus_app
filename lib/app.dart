import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/auth_provider.dart';
import 'providers/waste_provider.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

// Kelas utama aplikasi yang tidak memiliki state (stateless)
class ReDusApp extends StatelessWidget {
  const ReDusApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Menggunakan MultiProvider untuk menyediakan state management ke seluruh aplikasi
    return MultiProvider(
      providers: [
        // Provider untuk mengelola autentikasi pengguna
        ChangeNotifierProvider(create: (_) => WasteProvider()),
        // Provider untuk mengelola data sampah
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      // Menggunakan Consumer untuk mendengarkan perubahan pada AuthProvider
      child: Consumer<AuthProvider>(
        builder: (context, auth, _) {
          // Mengembalikan MaterialApp dengan tema hijau dan home screen berdasarkan status login
          return MaterialApp(
            debugShowCheckedModeBanner: false, // Menyembunyikan banner debug
            title: 'RE-DUS (Supabase)', // Judul aplikasi
            theme: ThemeData(primarySwatch: Colors.green), // Tema utama hijau
            // Jika pengguna sudah login, tampilkan HomeScreen, jika tidak LoginScreen
            home: auth.isLoggedIn
                ? const HomeScreen()
                : const LoginScreen(),
          );
        },
      ),
    );
  }
}
