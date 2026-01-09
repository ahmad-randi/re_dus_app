import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/waste_request.dart';

// Provider untuk mengelola data permintaan sampah
class WasteProvider with ChangeNotifier {
  final SupabaseClient _supabase = Supabase.instance.client; // Klien Supabase untuk akses database
  List<WasteRequest> _requests = []; // List untuk menyimpan permintaan sampah
  bool _loading = false; // Status apakah sedang loading data

  // Getter untuk mendapatkan list requests (tidak bisa diubah langsung)
  List<WasteRequest> get requests => List.unmodifiable(_requests);
  // Getter untuk status loading
  bool get loading => _loading;

  // Konstruktor, otomatis fetch data saat provider dibuat
  WasteProvider() {
    fetchRequests();
  }

  // Fungsi untuk mengambil semua permintaan dari database
  Future<void> fetchRequests() async {
    try {
      _loading = true; // Set loading true
      notifyListeners(); // Update UI

      // Query ke tabel 'waste_request', urutkan berdasarkan created_at descending
      final resp = await _supabase.from('waste_request').select().order('created_at', ascending: false) as List<dynamic>?;
      if (resp == null) {
        _requests = []; // Jika tidak ada data, kosongkan list
      } else {
        // Parse setiap item dari response ke WasteRequest
        _requests = resp.map((e) => WasteRequest.fromMap(Map<String, dynamic>.from(e as Map))).toList();
      }
    } catch (e) {
      debugPrint('fetchRequests error: $e'); // Print error untuk debug
    } finally {
      _loading = false; // Set loading false
      notifyListeners(); // Update UI
    }
  }

  // Fungsi untuk menambah permintaan baru
  Future<void> addRequest(WasteRequest r) async {
    try {
      _loading = true; // Set loading true
      notifyListeners();

      // Insert data ke tabel 'waste_request'
      await _supabase.from('waste_request').insert({
        'name': r.name,
        'phone': r.phone,
        'type': r.type,
        'weight_kg': r.weightKg,
        'address': r.address,
        'collected': r.collected,
      });

      // Fetch ulang data setelah insert
      await fetchRequests();
    } catch (e) {
      debugPrint('addRequest error: $e');
      rethrow; // Lempar error ke pemanggil
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  // Fungsi untuk toggle status collected (sudah dijemput atau belum)
  Future<void> toggleCollected(String id) async {
    try {
      // Cari index request berdasarkan id
      final idx = _requests.indexWhere((r) => r.id == id);
      if (idx == -1) return; // Jika tidak ditemukan, keluar

      final newVal = !_requests[idx].collected; // Toggle nilai
      // Update di database
      await _supabase.from('waste_request').update({'collected': newVal}).eq('id', id);

      // Update di list lokal
      _requests[idx].collected = newVal;
      notifyListeners(); // Update UI
    } catch (e) {
      debugPrint('toggleCollected error: $e');
    }
  }

  // Fungsi untuk menghapus permintaan
  Future<void> removeRequest(String id) async {
    try {
      // Delete dari database
      await _supabase.from('waste_request').delete().eq('id', id);
      // Hapus dari list lokal
      _requests.removeWhere((r) => r.id == id);
      notifyListeners(); // Update UI
    } catch (e) {
      debugPrint('removeRequest error: $e');
    }
  }

  // Fungsi untuk mendapatkan statistik
  Map<String, dynamic> getStats() {
    final total = _requests.length; // Total jumlah permintaan
    // Hitung total berat
    final totalKg = _requests.fold(0.0, (p, e) => p + e.weightKg);
    // Hitung berat per jenis
    final byType = <String, double>{};
    for (var r in _requests) {
      byType[r.type] = (byType[r.type] ?? 0) + r.weightKg;
    }
    // Kembalikan map statistik
    return {'total': total, 'totalKg': totalKg, 'byType': byType};
  }
}
