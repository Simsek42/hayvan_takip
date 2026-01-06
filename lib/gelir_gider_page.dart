import 'package:flutter/material.dart';

class GelirGiderPage extends StatelessWidget {
  const GelirGiderPage({super.key});

  // Uygulama Renk Paleti
  static const Color primaryNavy = Color(0xFF1A237E); // BenimSürüm Laciverti
  static const Color accentOrange = Color(0xFFF4511E); // Vurgu Turuncusu
  static const Color bgGrey = Color(0xFFF5F5F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgGrey,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: primaryNavy),
        title: const Text(
          "Gelir/Gider",
          style: TextStyle(color: primaryNavy, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add, color: primaryNavy, size: 30),
          ),
        ],
      ),
      body: Column(
        children: [
          /// 💰 Güncel Bakiye Paneli
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            color: Colors.grey[600], // Resimdeki gri üst panel
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Güncel Bakiye",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                SizedBox(height: 8),
                Text(
                  "₺ 0.00", // Para birimini istediğin gibi değiştirebilirsin
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                /// 📊 Gelir - Gider Özet Kartları
                Row(
                  children: [
                    // Gelir Kartı
                    Expanded(
                      child: _SummaryCard(
                        title: "Gelir",
                        amount: "₺ 0.00",
                        icon: Icons.trending_up,
                        iconColor: Colors.blue[900]!,
                        textColor: accentOrange,
                        isSelected: true,
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Gider Kartı
                    Expanded(
                      child: _SummaryCard(
                        title: "Gider",
                        amount: "₺ 0.00",
                        icon: Icons.account_balance_wallet,
                        iconColor: Colors.grey,
                        textColor: accentOrange,
                        isSelected: false,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                /// 🔍 Arama Çubuğu
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      icon: Icon(Icons.search, color: primaryNavy),
                      hintText: "Tarih, Ad, Notlar",
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// 📜 Kayıt Listesi (Boş Durum)
          const Expanded(
            child: Center(
              child: Text(
                "Kayıt Bulunamadı",
                style: TextStyle(
                  color: primaryNavy,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Özel Özet Kartı Bileşeni
class _SummaryCard extends StatelessWidget {
  final String title;
  final String amount;
  final IconData icon;
  final Color iconColor;
  final Color textColor;
  final bool isSelected;

  const _SummaryCard({
    required this.title,
    required this.amount,
    required this.icon,
    required this.iconColor,
    required this.textColor,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: isSelected ? Border.all(color: Colors.blue[900]!, width: 2) : null,
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor),
          const SizedBox(height: 8),
          Text(
            "$title (0)",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 4),
          Text(
            amount,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}