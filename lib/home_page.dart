import 'package:flutter/material.dart';
import 'animal_list_page.dart';
import 'sut_performans_page.dart';
import 'ureme_takibi_page.dart';
import 'gelir_gider_page.dart';
import 'SuruyeBakisPage.dart';
import 'package:hayvan_takip/services/supabase_service.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.purple[900],
        title: Center(
          child: CircleAvatar(
            radius: 80,
            backgroundImage: const AssetImage('assets/haytekfarm.jpeg'),
            backgroundColor: Colors.purple[900],
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(
              onPressed: () {},
              icon: CircleAvatar(
                backgroundColor: Colors.purple[900],
                radius: 25,
                child: ClipOval(
                  child: Image.asset(
                    'assets/çan.jpeg',
                    fit: BoxFit.cover,
                    width: 50,
                    height: 50,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 20.0),
          child: Column(
            children: [
              // ÜST 4 BUTON
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildGridItem('assets/hayvankayıt2.jpeg', 'Hayvan\nKaydı'),
                  _buildGridItem('assets/süt.jpeg', 'Süt\nPerformansı'),
                  _buildGridItem('assets/ureme.jpeg', 'Üreme\nTakibi'),
                  _buildGridItem('assets/gelirgider.jpeg', 'Gelir\nGider'),
                ],
              ),

              const SizedBox(height: 40),

              // ORTA PANEL
              Column(
                children: [
                  Row(
                    children: [
                      FutureBuilder<List<Map<String, dynamic>>>(
                        future: SupabaseService().getAllAnimals(),
                        builder: (context, snapshot) {
                          // Veri gelene kadar "..." göster, gelince sayıyı yazdır
                          String countValue = snapshot.hasData ? snapshot.data!.length.toString() : "...";

                          return _infoCard(
                            icon: Icons.agriculture,
                            title: 'Toplam İnek',
                            value: countValue,
                            iconColor: Colors.green,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const SuruyeBakisPage()),
                              );
                            },
                          );
                        },
                      ),
                      _infoCard(
                        icon: Icons.warning_amber_rounded,
                        title: 'Uyarı',
                        value: '3',
                        iconColor: Colors.orange,
                        onTap: () {}, // Şimdilik boş bırakabilirsin
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 8),
                      ],
                    ),
                    child: Column(
                      children: const [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.local_drink, color: Colors.blue),
                            SizedBox(width: 8),
                            Text(
                              'Günlük Süt Verimi',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Text(
                          '1.250 L',
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                            color: Colors.purple,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 8),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Row(
                          children: [
                            Icon(Icons.task_alt, color: Colors.green),
                            SizedBox(width: 8),
                            Text(
                              'Bugün Yapılacaklar',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text('• 145 numara – Aşılama'),
                        Text('• 203 numara – Kontrol'),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.purple[900],
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });

          // BURAYI EKLEYİN:
          if (index == 1) { // Eğer 2. butona (Tüm Hayvanlar/Sürüye Bakış) basıldıysa
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SuruyeBakisPage()),
            );
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: ClipOval(
              child: Image.asset(
                'assets/anasayfa.jpeg',
                height: 70,
                width: 70,
                fit: BoxFit.cover,
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: ClipOval(
              child: Image.asset(
                'assets/tümhayvanlar.jpeg',
                height: 70,
                width: 70,
                fit: BoxFit.cover,
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: ClipOval(
              child: Image.asset(
                'assets/not.jpeg',
                height: 70,
                width: 70,
                fit: BoxFit.cover,
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: ClipOval(
              child: Image.asset(
                'assets/veteriner.jpeg',
                height: 70,
                width: 70,
                fit: BoxFit.cover,
              ),
            ),
            label: '',
          ),
        ],
      ),
    );
  }

  // ÜSTTEKİ 4 BUTON
  Widget _buildGridItem(String assetPath, String label) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (label.contains('Hayvan')) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AnimalListPage(),
              ),
            );
          } else if (label.contains('Süt')) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const MilkPerformancePage(),
              ),
            );
          } else if (label.contains('Üreme')) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const UremeTakibiPage(),
              ),
            );
          } else if (label.contains('Gelir')) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const GelirGiderPage(),
              ),
            );
          }
        },
        child: Column(
          children: [
            ClipOval(
              child: Image.asset(
                assetPath,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF1B5E20),
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.all(6),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(color: Colors.black12, blurRadius: 8),
            ],
          ),
          child: Row(
            children: [
              Icon(icon, size: 34, color: iconColor),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    title,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
} // <--- BU PARANTEZ TÜM CLASS'I KAPATIR, EN SONDA OLMALIDIR