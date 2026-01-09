// Model untuk menyimpan data profil pengguna
class UserProfile {
  String name; // Nama pengguna
  String email; // Email pengguna
  String location; // Lokasi pengguna
  String avatar; // URL avatar pengguna

  // Konstruktor untuk membuat objek UserProfile
  UserProfile({
    required this.name, // Nama wajib diisi
    required this.email, // Email wajib diisi
    required this.location, // Lokasi wajib diisi
    this.avatar = "https://i.pravatar.cc/150?img=2", // Avatar default jika tidak diberikan
  });
}
