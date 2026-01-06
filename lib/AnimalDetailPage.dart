import 'package:flutter/material.dart';

class AnimalDetailPage extends StatelessWidget {
  final Map<String, dynamic> animal; // Diğer sayfadan gelen hayvan bilgileri

  const AnimalDetailPage({super.key, required this.animal});

  @override
  Widget build(BuildContext context) {
    const Color primaryPurple = Color(0xFF6A1B9A);

    return Scaffold(
      appBar: AppBar(
        title: Text("${animal['ear_tag']} Detayı"),
        backgroundColor: primaryPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Üst Kısım: Hayvan İkonu ve Küpe Numarası
            const Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: primaryPurple,
                child: Icon(Icons.pets, size: 50, color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),

            // Bilgi Kartı
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildDetailRow(Icons.fingerprint, "Küpe / Animal ID", animal['ear_tag']),
                    const Divider(),
                    _buildDetailRow(Icons.category, "Tür", animal['animal_type']),
                    const Divider(),
                    _buildDetailRow(Icons.straighten, "Cins (Irk)", animal['breed']),
                    const Divider(),
                    _buildDetailRow(Icons.wc, "Cinsiyet", animal['gender'] ?? "Belirtilmemiş"),
                    const Divider(),
                    _buildDetailRow(Icons.location_on, "Kaldığı Yer (Ağıl/Bölüm)", animal['location'] ?? "Belirtilmemiş"),
                    const Divider(),
                    _buildDetailRow(Icons.info, "Durum", animal['status'] ?? "Belirtilmemiş"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Bilgi satırlarını oluşturmak için yardımcı fonksiyon
  Widget _buildDetailRow(IconData icon, String title, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.purple[700]),
          const SizedBox(width: 15),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const Spacer(),
          Text(value ?? "-", style: const TextStyle(fontSize: 16, color: Colors.black87)),
        ],
      ),
    );
  }
}