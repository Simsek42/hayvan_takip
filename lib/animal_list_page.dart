import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'AnimalDetailPage.dart';

class AnimalListPage extends StatefulWidget {
  const AnimalListPage({super.key});

  @override
  State<AnimalListPage> createState() => _AnimalListPageState();
}

class _AnimalListPageState extends State<AnimalListPage> {
  static const Color primaryPurple = Color(0xFF6A1B9A);

  // Arama için gerekli değişkenler
  String searchQuery = "";
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryPurple,
        title: const Text("Hayvan Kaydı"),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryPurple,
        onPressed: () {}, // Hayvan ekleme buraya gelecek
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        // Supabase'den verileri çekiyoruz (Tablo adının 'animals' olduğunu varsayıyorum)
        future: Supabase.instance.client.from('animals').select(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: primaryPurple));
          }
          if (snapshot.hasError) {
            return const Center(child: Text("Veri yüklenirken hata oluştu."));
          }

          final allAnimals = snapshot.data ?? [];

          // ARAMA FİLTRESİ: Kullanıcı yazıyorsa listeyi filtrele
          final filteredAnimals = allAnimals.where((animal) {
            final earTag = animal['ear_tag'].toString().toLowerCase();
            return earTag.contains(searchQuery.toLowerCase());
          }).toList();

          // Sayıları hesapla (Filtrelenmemiş ana veri üzerinden)
          int inekCount = allAnimals.where((a) => a['animal_type'] == 'İnek').length;
          int duveCount = allAnimals.where((a) => a['animal_type'] == 'Düve').length;
          int tosunCount = allAnimals.where((a) => a['animal_type'] == 'Tosun').length;
          int danaCount = allAnimals.where((a) => a['animal_type'] == 'Dana').length;
          int buzagiCount = allAnimals.where((a) => a['animal_type'] == 'Buzağı').length;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 🔍 Arama Kutusu
                TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() { searchQuery = value; });
                  },
                  decoration: InputDecoration(
                    hintText: "Küpe ID / Hayvan ID ara",
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: searchQuery.isNotEmpty
                        ? IconButton(icon: const Icon(Icons.clear), onPressed: () {
                      _searchController.clear();
                      setState(() { searchQuery = ""; });
                    })
                        : null,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 16),

                // EĞER ARAMA YAPILIYORSA SONUÇLARI GÖSTER
                if (searchQuery.isNotEmpty) ...[
                  const Text("Arama Sonuçları", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ...filteredAnimals.map((animal) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.pets, color: primaryPurple),
                      title: Text("Küpe: ${animal['ear_tag']}"),
                      subtitle: Text("${animal['animal_type']} - ${animal['breed']}"),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        // Tıklanan hayvanın bilgilerini Detay Sayfasına gönderiyoruz
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AnimalDetailPage(animal: animal),
                          ),
                        );
                      },
                    ),
                  )).toList(),
                ]
                // ARAMA YAPILMIYORSA ESKİ DÜZENİ GÖSTER
                else ...[
                  /// 🐄 Hayvan Sayıları
                  SizedBox(
                    height: 120,
                    child: GridView.count(
                      crossAxisCount: 5,
                      physics: const NeverScrollableScrollPhysics(),
                      childAspectRatio: 0.7,
                      children: [
                        _AnimalCountCard(title: "İnek", count: inekCount, imagePath: "assets/inek.jpeg"),
                        _AnimalCountCard(title: "Düve", count: duveCount, imagePath: "assets/duve.jpeg"),
                        _AnimalCountCard(title: "Tosun", count: tosunCount, imagePath: "assets/tosun.jpeg"),
                        _AnimalCountCard(title: "Dana", count: danaCount, imagePath: "assets/dana.jpeg"),
                        _AnimalCountCard(title: "Buzağı", count: buzagiCount, imagePath: "assets/buzagi.jpeg"),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  /// 📊 Pasta Grafik
                  SizedBox(
                    height: 220,
                    child: PieChart(
                      PieChartData(
                        centerSpaceRadius: 45,
                        sectionsSpace: 2,
                        sections: _buildChartSections(inekCount, duveCount, tosunCount, danaCount, buzagiCount),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  List<PieChartSectionData> _buildChartSections(int i, int d, int t, int da, int b) {
    return [
      PieChartSectionData(value: i.toDouble(), title: 'İnek', color: Colors.purple[400], radius: 60),
      PieChartSectionData(value: d.toDouble(), title: 'Düve', color: Colors.green, radius: 60),
      PieChartSectionData(value: t.toDouble(), title: 'Tosun', color: Colors.red, radius: 60),
      PieChartSectionData(value: da.toDouble(), title: 'Dana', color: Colors.orange, radius: 60),
      PieChartSectionData(value: b.toDouble(), title: 'Buzağı', color: Colors.blue, radius: 60),
    ];
  }
}

class _AnimalCountCard extends StatelessWidget {
  final String title;
  final int count;
  final String imagePath;
  const _AnimalCountCard({required this.title, required this.count, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipOval(child: Image.asset(imagePath, width: 55, height: 55, fit: BoxFit.cover)),
        const SizedBox(height: 8),
        Text("$count", style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(title, style: const TextStyle(fontSize: 10, color: Colors.grey)),
      ],
    );
  }
}