import 'package:flutter/material.dart';

class SuruyeBakisPage extends StatelessWidget {
  const SuruyeBakisPage({super.key});

  // Renk Paleti
  static const Color primaryNavy = Color(0xFF1A237E); // BenimSürüm Laciverti
  static const Color accentOrange = Color(0xFFF4511E); // Turuncu
  static const Color softGrey = Color(0xFFF8F9FA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softGrey,
      appBar: AppBar(
        backgroundColor: primaryNavy,
        elevation: 0,
        title: const Text("Sürüye Bakış", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none, color: Colors.white)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// 1. Üst Özet Paneli (Mavi Alan)
            _buildTopHeader(),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 2. Hızlı Erişim Kartları (Mali Rapor & Senkronizasyon)
                  Row(
                    children: [
                      Expanded(child: _buildActionCard("Mali Rapor", Icons.bar_chart, Colors.indigo)),
                      const SizedBox(width: 12),
                      Expanded(child: _buildActionCard("Senk.", Icons.science_outlined, Colors.blue)),
                    ],
                  ),

                  const SizedBox(height: 24),

                  /// 3. Sürü Detay Kartı (Resimdeki İnekli Bölüm)
                  _buildDetailedStatusCard(),

                  const SizedBox(height: 24),

                  /// 4. Ekstra: Sürü Sağlık Durumu (Benim Eklediğim Bölüm)
                  const Text("Sürü Sağlık Durumu", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryNavy)),
                  const SizedBox(height: 12),
                  _buildHealthIndicator(),

                  const SizedBox(height: 24),

                  /// 5. Ekstra: Yaklaşan İşlemler Listesi
                  const Text("Yaklaşan Görevler", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryNavy)),
                  const SizedBox(height: 12),
                  _buildUpcomingTask("Aşılama Zamanı", "5 İnek - Yarın", Colors.orange),
                  _buildUpcomingTask("Kurudaki Hayvanlar", "2 İnek - 3 Gün Kaldı", Colors.blue),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Mavi Üst Panel
  Widget _buildTopHeader() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: primaryNavy,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text("Merhaba İşletmeci,", style: TextStyle(color: Colors.white70, fontSize: 16)),
          SizedBox(height: 8),
          Text("Sürünün durumu bugün gayet iyi!", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  /// İnek Simgeli Ana Kart
  Widget _buildDetailedStatusCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          const Icon(Icons.agriculture, size: 60, color: primaryNavy), // Buraya inek ikonu gelecek
          _buildInfoItem("1", "Tüm\nHayvanlar"),
          _buildInfoItem("1", "Sağmal"),
          _buildInfoItem("1", "Gebe"),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String count, String label) {
    return Column(
      children: [
        Text(count, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: primaryNavy)),
        Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildActionCard(String title, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const Spacer(),
          const Icon(Icons.chevron_right, size: 16, color: Colors.grey),
        ],
      ),
    );
  }

  /// Sürü Sağlık İndikatörü
  Widget _buildHealthIndicator() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [Text("Genel Sağlık Skoru"), Text("%92", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green))],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(value: 0.92, backgroundColor: Colors.grey[200], color: Colors.green, minHeight: 8),
        ],
      ),
    );
  }

  Widget _buildUpcomingTask(String title, String subtitle, Color color) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color.withOpacity(0.1), child: Icon(Icons.event, color: color)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14),
      ),
    );
  }
}