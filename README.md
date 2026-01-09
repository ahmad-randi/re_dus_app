# re_dus_app

Aplikasi Flutter untuk pengelolaan pengumpulan sampah (RE-DUS - Waste Collection) menggunakan Supabase sebagai backend.

## Deskripsi Proyek

Aplikasi ini memungkinkan pengguna untuk mengelola permintaan penjemputan sampah, melihat statistik, dan melacak profil pengguna. Aplikasi ini menggunakan Provider untuk state management dan Supabase untuk penyimpanan data.

## Struktur Folder

### Root Level
- `analysis_options.yaml`: Konfigurasi analisis kode Dart.
- `key.txt`: File untuk menyimpan kunci atau konfigurasi sensitif (tidak disarankan untuk production).
- `pubspec.yaml`: File konfigurasi proyek Flutter, termasuk dependensi.
- `re_dus_app.iml`: File konfigurasi IntelliJ IDEA.

### android/
Folder untuk konfigurasi Android:
- `build.gradle.kts`: Script build Gradle untuk aplikasi Android.
- `gradle.properties`: Properti Gradle.
- `gradlew` & `gradlew.bat`: Wrapper Gradle untuk build.
- `local.properties`: Properti lokal Android.
- `settings.gradle.kts`: Pengaturan Gradle.
- `app/`: Subfolder untuk aplikasi Android dengan konfigurasi build dan sumber.

### ios/
Folder untuk konfigurasi iOS:
- `Flutter/`: File Flutter untuk iOS.
- `Runner/`: Kode runner iOS, termasuk AppDelegate dan Info.plist.
- `Runner.xcodeproj/`: Proyek Xcode.
- `RunnerTests/`: Test untuk iOS.

### lib/
Folder utama untuk kode Dart aplikasi:
- `app.dart`: Widget root aplikasi, setup MultiProvider dan navigasi utama.
- `main.dart`: Entry point aplikasi, inisialisasi Supabase dan menjalankan app.
- `models/`: Model data.
  - `user_profile.dart`: Model untuk profil pengguna.
  - `waste_request.dart`: Model untuk permintaan sampah, dengan factory untuk parsing dari database.
- `pages/`: Halaman-halaman aplikasi.
  - `add_request_page.dart`: Halaman untuk menambah permintaan penjemputan sampah.
  - `profile_page.dart`: Halaman profil pengguna dengan statistik SDG.
  - `requests_page.dart`: Halaman daftar permintaan sampah.
  - `stats_page.dart`: Halaman statistik dengan grafik pie chart.
- `providers/`: State management menggunakan Provider.
  - `auth_provider.dart`: Mengelola autentikasi pengguna (login/logout sederhana).
  - `waste_provider.dart`: Mengelola data permintaan sampah dari Supabase.
- `screens/`: Layar utama aplikasi.
  - `home_screen.dart`: Layar utama dengan bottom navigation.
  - `login_screen.dart`: Layar login.
- `widgets/`: Widget reusable.
  - `request_card.dart`: Widget untuk menampilkan kartu permintaan sampah.

### build/, ios/, linux/, macos/, web/, windows/
Folder build output untuk berbagai platform.

### test/
- `widget_test.dart`: Test dasar widget Flutter.

## Penjelasan Detail Fungsi Kode

### main.dart
- **Fungsi utama**: Inisialisasi aplikasi.
- `main()`: Memastikan binding widget, inisialisasi Supabase dengan URL dan anon key, lalu menjalankan `ReDusApp()`.

### app.dart
- **ReDusApp**: StatelessWidget root.
- `build()`: Setup MultiProvider dengan `WasteProvider` dan `AuthProvider`. Menggunakan Consumer untuk AuthProvider untuk menentukan home screen berdasarkan status login (HomeScreen jika login, LoginScreen jika tidak).

### Models
- **UserProfile**: Kelas data untuk profil pengguna dengan properti name, email, location, avatar.
- **WasteRequest**: Kelas data untuk permintaan sampah. Konstruktor untuk membuat instance, factory `fromMap()` untuk parsing dari Map (dari database).

### Providers
- **AuthProvider**: Mengelola autentikasi.
  - `_loggedIn`: Status login.
  - `_users`: Map sederhana username-password.
  - `login()`: Mengecek kredensial dan set status login.
  - `register()`: Menambah user baru.
  - `logout()`: Set logout.

- **WasteProvider**: Mengelola data sampah.
  - `_supabase`: Client Supabase.
  - `_requests`: List WasteRequest.
  - `_loading`: Status loading.
  - `fetchRequests()`: Ambil data dari tabel 'waste_request' Supabase, parse ke list.
  - `addRequest()`: Insert request baru ke database, lalu fetch ulang.
  - `toggleCollected()`: Update status collected di database.
  - `removeRequest()`: Delete request dari database.
  - `getStats()`: Hitung statistik total, total kg, dan by type.

### Screens
- **LoginScreen**: StatefulWidget untuk login.
  - Form dengan username dan password.
  - `_submit()`: Validasi form, panggil auth.login(), tampilkan snackbar hasil.

- **HomeScreen**: StatefulWidget utama.
  - BottomNavigationBar dengan 4 tab: Requests, Add, Stats, Profile.
  - `_pages`: List widget pages, dengan callback untuk navigasi.

### Pages
- **RequestsPage**: StatelessWidget daftar requests.
  - Jika loading, tampil CircularProgressIndicator.
  - Jika kosong, tampil pesan dan tombol add.
  - ListView dengan RequestCard, RefreshIndicator untuk pull-to-refresh.

- **AddRequestPage**: StatefulWidget form add request.
  - Form fields: name, phone, type (dropdown), weight, address.
  - Validasi input.
  - `_submit()`: Buat WasteRequest, panggil prov.addRequest(), clear form jika sukses.

- **StatsPage**: StatelessWidget statistik.
  - Tampil total requests, total kg.
  - PieChart untuk distribusi by type menggunakan fl_chart.
  - List rincian per type.

- **ProfilePage**: StatelessWidget profil.
  - Tampil avatar, name, email, location.
  - Statistik SDG: total aksi, total kg, progress (dari total/50), streak hari unik.
  - Riwayat aksi: List 10 terbaru dengan status collected.

### Widgets
- **RequestCard**: StatelessWidget untuk item request.
  - Tampil detail: type, weight, name, phone, address, createdAt.
  - Tombol toggle collected, delete dengan dialog konfirmasi.

## Dependensi Utama
- `flutter`: Framework utama.
- `supabase_flutter`: Integrasi Supabase.
- `provider`: State management.
- `fl_chart`: Untuk grafik pie chart di StatsPage.

## Cara Menjalankan
1. Pastikan Flutter SDK terinstall.
2. Jalankan `flutter pub get` untuk install dependensi.
3. Jalankan `flutter run` untuk menjalankan aplikasi.

## Catatan
- Autentikasi sederhana menggunakan map in-memory, tidak aman untuk production.
- Supabase URL dan key hardcoded, sebaiknya gunakan environment variables.
- Aplikasi ini fokus pada pengelolaan sampah untuk tujuan SDG (Sustainable Development Goals).
