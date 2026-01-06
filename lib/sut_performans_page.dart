import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class MilkPerformancePage extends StatelessWidget {
  const MilkPerformancePage({super.key});

  static const Color primaryPurple = Color(0xFF6A1B9A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryPurple,
        title: const Text("Süt Performansı"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🔢 Özet Kartlar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _SummaryCard(title: "Bugün", value: "1.250 L"),
                _SummaryCard(title: "Sağmal", value: "48"),
                _SummaryCard(title: "Ortalama", value: "26 L"),
              ],
            ),

            const SizedBox(height: 32),

            /// 📈 Günlük Süt Grafiği
            const Text(
              "Günlük Süt Verimi",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            SizedBox(
              height: 220,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: false),
                  titlesData: FlTitlesData(show: true),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 900),
                        FlSpot(1, 980),
                        FlSpot(2, 1020),
                        FlSpot(3, 1100),
                        FlSpot(4, 1150),
                        FlSpot(5, 1200),
                        FlSpot(6, 1250),
                      ],
                      isCurved: true,
                      color: primaryPurple,
                      barWidth: 4,
                      dotData: FlDotData(show: false),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            /// 🐄 En Çok Verenler
            const Text(
              "En Çok Süt Verenler",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            _MilkCowTile(id: "TR-145", milk: "34 L"),
            _MilkCowTile(id: "TR-203", milk: "32 L"),
            _MilkCowTile(id: "TR-087", milk: "31 L"),
          ],
        ),
      ),
    );
  }
}

/// 🔢 Özet Kart
class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;

  const _SummaryCard({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 105,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6),
        ],
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6A1B9A),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

/// 🐄 Liste Elemanı
class _MilkCowTile extends StatelessWidget {
  final String id;
  final String milk;

  const _MilkCowTile({
    required this.id,
    required this.milk,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.local_drink, color: Colors.purple),
        title: Text(id),
        trailing: Text(
          milk,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}