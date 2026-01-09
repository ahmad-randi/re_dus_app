import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/waste_provider.dart';

// Halaman untuk menampilkan statistik sampah
class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<WasteProvider>(builder: (context, prov, _) { // Mendengarkan WasteProvider
      final stats = prov.getStats(); // Ambil statistik
      final byType = stats['byType'] as Map<String, double>; // Map berat per jenis

      return Padding(
        padding: const EdgeInsets.all(16.0), // Padding
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Total permintaan: ${stats['total']}'), // Tampil total permintaan
          Text('Total berat (kg): ${stats['totalKg'].toStringAsFixed(2)}'), // Tampil total berat
          const SizedBox(height: 20), // Spasi
          const Text('Grafik Per Jenis Sampah (KG)', style: TextStyle(fontWeight: FontWeight.bold)), // Judul grafik
          const SizedBox(height: 16), // Spasi
          Expanded(
            child: PieChart( // Grafik pie
              PieChartData(
                sectionsSpace: 3, // Spasi antar section
                centerSpaceRadius: 40, // Radius ruang tengah
                sections: _generateChartSections(byType), // Generate sections
              ),
            ),
          ),
          const SizedBox(height: 20), // Spasi
          const Text('Rincian per jenis:', style: TextStyle(fontWeight: FontWeight.bold)), // Judul rincian
          const SizedBox(height: 8), // Spasi
          Expanded(
            child: ListView( // List rincian
              children: byType.entries
                  .map((e) => ListTile( // Untuk setiap entry
                        title: Text(e.key), // Nama jenis
                        trailing: Text('${e.value.toStringAsFixed(2)} kg'), // Berat
                      ))
                  .toList(), // Konversi ke list
            ),
          ),
        ]),
      );
    });
  }

  // Fungsi untuk generate sections pie chart
  List<PieChartSectionData> _generateChartSections(Map<String, double> data) {
    final colors = [Colors.green, Colors.blue, Colors.orange, Colors.redAccent, Colors.purple, Colors.teal]; // List warna
    int i = 0; // Index warna
    return data.entries.map((e) { // Map setiap entry
      final color = colors[i++ % colors.length]; // Ambil warna siklik
      return PieChartSectionData(
        value: e.value, // Nilai berat
        color: color, // Warna
        radius: 60, // Radius
        title: '${e.value.toStringAsFixed(1)}kg', // Judul dengan berat
        titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12), // Style judul
      );
    }).toList(); // Konversi ke list
  }
}
