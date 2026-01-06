import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class UremeTakibiPage extends StatelessWidget {
  const UremeTakibiPage({super.key});

  // Renk Tanımlamaları
  static const Color primaryPurple = Color(0xFF6A1B9A);
  static const Color chartNavy = Color(0xFF1A237E); // Uygulamanızdaki koyu lacivert

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: primaryPurple,
        title: const Text("Üreme Takibi", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔢 Durum Kartları
            SizedBox(
              height: 110,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  _StatusCard(title: 'Gebe', count: 20, color: Colors.green),
                  _StatusCard(title: 'Tohumlu', count: 15, color: Colors.purple),
                  _StatusCard(title: 'Sorunlu', count: 5, color: Colors.red),
                ],
              ),
            ),

            const SizedBox(height: 40),

            /// 📊 Grafikler Bölümü (Yan Yana)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Üreme Takibi - Pasta Grafik (Sola Yaslı)
                Expanded(
                  flex: 4,
                  child: Column(
                    children: [
                      const Text(
                        "Üreme Takibi",
                        style: TextStyle(fontWeight: FontWeight.bold, color: chartNavy),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        height: 180,
                        child: PieChart(
                          PieChartData(
                            centerSpaceRadius: 30,
                            sectionsSpace: 2,
                            sections: _getPieSections(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 12),

                // 2. Gebeler Grafiği - Bar Grafik (Eksen Çizgili)
                Expanded(
                  flex: 6,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Gebeler",
                          style: TextStyle(fontWeight: FontWeight.bold, color: chartNavy),
                        ),
                        const Text("Miktar", style: TextStyle(fontSize: 10, color: Colors.grey)),
                        const SizedBox(height: 15),
                        SizedBox(
                          height: 160,
                          child: BarChart(
                            BarChartData(
                              alignment: BarChartAlignment.spaceAround,
                              maxY: 20,
                              barGroups: _getBarGroups(),
                              gridData: FlGridData(show: false), // İç çizgiler kapalı

                              // ✅ Eksen Çizgileri (L Çerçeve)
                              borderData: FlBorderData(
                                show: true,
                                border: const Border(
                                  left: BorderSide(color: Colors.black38, width: 1),
                                  bottom: BorderSide(color: Colors.black38, width: 1),
                                  top: BorderSide.none,
                                  right: BorderSide.none,
                                ),
                              ),

                              titlesData: FlTitlesData(
                                // ✅ Y Ekseni Sayıları (Sol)
                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 28,
                                    getTitlesWidget: (value, meta) {
                                      return Text(
                                        value.toInt().toString(),
                                        style: const TextStyle(fontSize: 10, color: Colors.grey),
                                      );
                                    },
                                  ),
                                ),
                                rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                // ✅ X Ekseni Yazıları (Alt)
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    getTitlesWidget: (value, meta) {
                                      const style = TextStyle(fontSize: 9, fontWeight: FontWeight.bold);
                                      switch (value.toInt()) {
                                        case 0: return const Padding(padding: EdgeInsets.only(top: 6), child: Text('1-3', style: style));
                                        case 1: return const Padding(padding: EdgeInsets.only(top: 6), child: Text('4-6', style: style));
                                        case 2: return const Padding(padding: EdgeInsets.only(top: 6), child: Text('7', style: style));
                                        case 3: return const Padding(padding: EdgeInsets.only(top: 6), child: Text('8', style: style));
                                        case 4: return const Padding(padding: EdgeInsets.only(top: 6), child: Text('9', style: style));
                                        default: return const Text('');
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            "Ay",
                            style: TextStyle(fontSize: 10, color: chartNavy, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Pasta Grafik Dilimleri
  List<PieChartSectionData> _getPieSections() {
    return [
      PieChartSectionData(value: 50, title: 'Gebe', color: Colors.green, radius: 45, titleStyle: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold)),
      PieChartSectionData(value: 30, title: 'Tohumlu', color: Colors.purple, radius: 45, titleStyle: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold)),
      PieChartSectionData(value: 20, title: 'Sorunlu', color: Colors.red, radius: 45, titleStyle: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold)),
    ];
  }

  // Bar Grafik Verileri
  List<BarChartGroupData> _getBarGroups() {
    return [
      BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 12, color: chartNavy, width: 12, borderRadius: BorderRadius.circular(2))]),
      BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 18, color: chartNavy, width: 12, borderRadius: BorderRadius.circular(2))]),
      BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 8, color: chartNavy, width: 12, borderRadius: BorderRadius.circular(2))]),
      BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 14, color: chartNavy, width: 12, borderRadius: BorderRadius.circular(2))]),
      BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 5, color: chartNavy, width: 12, borderRadius: BorderRadius.circular(2))]),
    ];
  }
}

/// 🟩 Durum Kartı Bileşeni
class _StatusCard extends StatelessWidget {
  final String title;
  final int count;
  final Color color;
  const _StatusCard({required this.title, required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('$count', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}