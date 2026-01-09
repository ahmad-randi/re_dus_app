# Presentasi Aplikasi RE-DUS: Sistem Pengelolaan Pengumpulan Sampah Berbasis Flutter

---

## Slide 1: Judul dan Pengantar
- **Judul Presentasi**: Aplikasi RE-DUS - Kontribusi Digital untuk Pengelolaan Sampah dan Pencapaian SDG
- **Pembicara**: [Nama Anda]
- **Tanggal**: 9 Januari 2026
- **Deskripsi Singkat**: Aplikasi mobile berbasis Flutter yang dirancang untuk memfasilitasi pengelolaan permintaan penjemputan sampah, memantau statistik, dan mendukung inisiatif Sustainable Development Goals (SDG) terkait lingkungan.
- **Tujuan Presentasi**: Memperkenalkan fitur, arsitektur, dan potensi aplikasi ini sebagai solusi inovatif untuk masalah pengelolaan sampah di masyarakat.

## Slide 2: Latar Belakang dan Masalah
- **Masalah Global**: Pencemaran lingkungan akibat sampah yang tidak terkelola dengan baik, berkontribusi pada perubahan iklim dan kesehatan masyarakat.
- **Tantangan Lokal**: Kurangnya sistem terorganisir untuk pengumpulan sampah di tingkat komunitas, menyebabkan inefisiensi dan kesulitan tracking.
- **Relevansi SDG**: Mendukung SDG 3 (Kesehatan Baik), SDG 12 (Konsumsi dan Produksi Bertanggung Jawab), dan SDG 13 (Penanganan Perubahan Iklim).
- **Solusi yang Ditawarkan**: Aplikasi RE-DUS menyediakan platform digital untuk memudahkan permintaan penjemputan sampah, monitoring statistik, dan edukasi melalui data.

## Slide 3: Target Pengguna dan Manfaat
- **Target Pengguna**:
  - Masyarakat umum yang ingin mengelola sampah rumah tangga.
  - Organisasi lingkungan atau pemerintah daerah untuk koordinasi pengumpulan sampah.
  - Pengguna individu yang peduli dengan SDG dan ingin melacak kontribusi pribadi.
- **Manfaat Utama**:
  - Kemudahan akses layanan penjemputan sampah melalui aplikasi mobile.
  - Transparansi melalui statistik real-time dan riwayat aksi.
  - Edukasi tentang jenis sampah dan dampak lingkungan.
  - Kontribusi langsung terhadap pengurangan emisi karbon melalui pengelolaan sampah yang efisien.

---

## Slide 4: Struktur Proyek dan Arsitektur
- **Teknologi Utama**:
  - **Flutter**: Framework cross-platform untuk pengembangan UI yang responsif dan konsisten di Android, iOS, Web, dan Desktop.
  - **Supabase**: Platform backend-as-a-service untuk database real-time, autentikasi, dan penyimpanan data.
  - **Provider**: Library state management untuk mengelola status aplikasi secara efisien.
- **Arsitektur Kode**:
  - `lib/main.dart`: Titik masuk aplikasi, inisialisasi Supabase.
  - `lib/app.dart`: Konfigurasi root widget dengan MultiProvider.
  - `models/`: Struktur data (UserProfile, WasteRequest).
  - `providers/`: Logika bisnis dan interaksi database (AuthProvider, WasteProvider).
  - `screens/`: Layar utama (LoginScreen, HomeScreen).
  - `pages/`: Halaman navigasi (RequestsPage, AddRequestPage, StatsPage, ProfilePage).
  - `widgets/`: Komponen reusable (RequestCard).
- **Keunggulan Arsitektur**: Modular, scalable, dan mudah di-maintain dengan pemisahan concerns yang jelas.

## Slide 5: Fitur Utama Aplikasi
- **1. Autentikasi Pengguna**:
  - Login dengan username dan password (dapat dikembangkan dengan OAuth).
  - Manajemen sesi untuk keamanan akses.
- **2. Daftar Permintaan Penjemputan**:
  - Tampilan list permintaan dengan detail lengkap.
  - Fitur refresh otomatis dan manual untuk data terkini.
- **3. Penambahan Permintaan Baru**:
  - Formulir interaktif dengan validasi real-time.
  - Input jenis sampah (Plastik, Kertas, Logam, Organik), berat, dan lokasi.
- **4. Statistik dan Visualisasi Data**:
  - Grafik pie chart untuk distribusi jenis sampah.
  - Metrik total permintaan, berat, dan progress SDG.
- **5. Profil Pengguna**:
  - Informasi pribadi dan riwayat aksi.
  - Tracking streak harian dan pencapaian target.
- **6. Interaksi Tambahan**:
  - Toggle status penjemputan (collected/not collected).
  - Penghapusan permintaan dengan konfirmasi.
  - Navigasi intuitif via bottom navigation bar.
- **Dependensi Lain**: supabase_flutter, provider, fl_chart.

## Slide 6: Alur Kerja Pengguna
1. **Registrasi/Login**: Pengguna membuat akun atau masuk dengan kredensial.
2. **Navigasi Home**: Akses empat halaman utama melalui bottom navigation.
3. **Mengelola Permintaan**: Melihat, menambah, atau mengedit status permintaan.
4. **Monitoring Statistik**: Menganalisis data melalui grafik dan laporan.
5. **Melacak Profil**: Memantau kontribusi pribadi dan riwayat.
- **Flow Diagram**: [Deskripsi: Login → Home → Pages (Requests/Add/Stats/Profile) → Logout]

---

## Slide 7: Teknologi dan Dependensi
- **Framework dan Library**:
  - Flutter (UI Framework).
  - Supabase Flutter (Backend Integration).
  - Provider (State Management).
  - fl_chart (Data Visualization).
- **Platform Dukungan**: Android, iOS, Web, Windows, macOS, Linux.
- **Keamanan**: Penggunaan anon key Supabase untuk akses terbatas; rekomendasikan enkripsi data sensitif.
- **Performa**: Optimasi dengan lazy loading dan caching untuk pengalaman pengguna yang lancar.

---

## Slide 8: Demo Kode - Inisialisasi Aplikasi
```dart
// lib/main.dart
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'URL_Supabase_Anda',
    anonKey: 'KEY_PUBLIC_SUPABASE',
  );
  runApp(const ReDusApp());
}
```
- **Penjelasan**: Kode ini menginisialisasi koneksi ke Supabase sebelum menjalankan aplikasi, memastikan database siap digunakan.

---

## Slide 9: Demo Kode - Manajemen Data (WasteProvider)
```dart
// lib/providers/waste_provider.dart
Future<void> addRequest(WasteRequest r) async {
  _loading = true;
  notifyListeners();
  await _supabase.from('waste_request').insert({
    'name': r.name,
    'phone': r.phone,
    'type': r.type,
    'weight_kg': r.weightKg,
    'address': r.address,
  });
  await fetchRequests();
  _loading = false;
  notifyListeners();
}
```
- **Penjelasan**: Metode ini menambahkan permintaan baru ke database, memperbarui UI, dan menangani error dengan elegan.

---

## Slide 10: Demo UI - Layar Login
- **Deskripsi**: Formulir sederhana dengan field username dan password.
- **Fitur**: Validasi input, indikator loading saat submit, dan navigasi ke registrasi.
- **Screenshot Placeholder**: [Gambar: Form login dengan tema hijau]

---

## Slide 11: Demo UI - Layar Utama (Home)
- **Deskripsi**: Scaffold dengan AppBar (judul dan logout) dan BottomNavigationBar (4 tab).
- **Fitur**: Navigasi seamless antar halaman tanpa reload.
- **Screenshot Placeholder**: [Gambar: Bottom nav dengan ikon list, add, chart, person]

---

## Slide 12: Demo UI - Halaman Permintaan
- **Deskripsi**: ListView dengan RequestCard untuk setiap permintaan.
- **Fitur**: Pull-to-refresh, toggle collected, dan delete dengan dialog konfirmasi.
- **Screenshot Placeholder**: [Gambar: List kartu dengan detail sampah]

---

## Slide 13: Demo UI - Halaman Tambah Permintaan
- **Deskripsi**: Form dengan dropdown jenis sampah dan validasi.
- **Fitur**: Input berat dengan keyboard numerik, submit dengan loading.
- **Screenshot Placeholder**: [Gambar: Form input dengan tombol kirim]

---

## Slide 14: Demo UI - Halaman Statistik
- **Deskripsi**: Teks metrik dan PieChart dari fl_chart.
- **Fitur**: Visualisasi distribusi jenis sampah.
- **Screenshot Placeholder**: [Gambar: Grafik pie dengan warna berbeda per jenis]

---

## Slide 15: Demo UI - Halaman Profil
- **Deskripsi**: Avatar, statistik SDG, dan riwayat aksi.
- **Fitur**: Progress bar untuk target 50 aksi.
- **Screenshot Placeholder**: [Gambar: Profil dengan card statistik]

---

## Slide 16: Tantangan Pengembangan dan Solusi
- **Tantangan**:
  - Integrasi real-time dengan Supabase.
  - Manajemen state yang kompleks.
  - Validasi form dan error handling.
- **Solusi**:
  - Penggunaan Provider untuk state management yang reaktif.
  - Testing unit dan integrasi untuk memastikan stabilitas.
  - Dokumentasi kode dengan komentar untuk maintainability.

---

## Slide 17: Roadmap Pengembangan
- **Fitur Jangka Pendek**: Notifikasi push untuk status permintaan, integrasi GPS untuk lokasi.
- **Fitur Jangka Panjang**: Mode offline, analitik lanjutan, dan integrasi dengan platform e-commerce untuk daur ulang.
- **Skalabilitas**: Migrasi ke Supabase Pro untuk performa tinggi, dukungan multi-user enterprise.
- **Kolaborasi**: Open-source untuk kontribusi komunitas.

---

## Slide 18: Kesimpulan dan Q&A
- **Kesimpulan**: Aplikasi RE-DUS adalah inovasi digital yang mendukung pengelolaan sampah berkelanjutan, dengan fitur lengkap dan arsitektur yang solid. Potensi besar untuk dampak positif terhadap lingkungan.
- **Kontak**: [Email/LinkedIn Anda]
- **Pertanyaan?**: Terima kasih atas perhatiannya. Sesi tanya jawab dibuka.