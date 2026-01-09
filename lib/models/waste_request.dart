// Model untuk menyimpan data permintaan penjemputan sampah
class WasteRequest {
  String id; // ID unik permintaan
  String name; // Nama pemohon
  String phone; // Nomor telepon
  String type; // Jenis sampah (Plastik, Kertas, dll.)
  double weightKg; // Berat sampah dalam kg
  String address; // Alamat penjemputan
  DateTime createdAt; // Tanggal dibuat
  bool collected; // Status apakah sudah dijemput

  // Konstruktor untuk membuat objek WasteRequest
  WasteRequest({
    required this.id, // ID wajib
    required this.name, // Nama wajib
    required this.phone, // Telepon wajib
    required this.type, // Jenis wajib
    required this.weightKg, // Berat wajib
    required this.address, // Alamat wajib
    DateTime? createdAt, // Tanggal opsional, default sekarang
    this.collected = false, // Default belum dijemput
  }) : createdAt = createdAt ?? DateTime.now(); // Jika tidak diberikan, gunakan waktu sekarang

  // Factory method untuk membuat objek dari data Map (biasanya dari database)
  factory WasteRequest.fromMap(Map<String, dynamic> m) {
    // Mengambil nilai weight, menangani berbagai format
    final weightRaw = m['weight_kg'] ?? m['weightKg'] ?? 0;

    return WasteRequest(
      id: m['id'].toString(), // ID sebagai string
      name: m['name'] ?? '', // Nama, default kosong
      phone: m['phone'] ?? '', // Telepon, default kosong
      type: m['type'] ?? 'Plastik', // Jenis, default Plastik
      weightKg: (weightRaw is num)
          ? weightRaw.toDouble() // Jika sudah number, konversi ke double
          : double.tryParse(weightRaw.toString()) ?? 0, // Jika string, parse ke double
      address: m['address'] ?? '', // Alamat, default kosong
      createdAt: DateTime.tryParse(
              (m['created_at'] ?? m['createdAt']).toString()) ??
          DateTime.now(), // Parse tanggal, default sekarang
      collected: m['collected'] ?? false, // Status collected, default false
    );
  }
}
