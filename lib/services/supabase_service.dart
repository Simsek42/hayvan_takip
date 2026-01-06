import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final _supabase = Supabase.instance.client;

  // 1. Mevcut fonksiyonun (Hayvanları Listeleme)
  Future<List<Map<String, dynamic>>> getAllAnimals() async {
    final response = await _supabase.from('animals').select();
    return response;
  }

  // 2. YENİ EKLEYECEĞİN KISIM (Hayvan Ekleme)
  // Bu fonksiyon dışarıdan bir veri paketi (map) alır ve tabloya yerleştirir.
  Future<void> addAnimal(Map<String, dynamic> animalData) async {
    try {
      await _supabase.from('animals').insert(animalData);
    } catch (e) {
      // Bir hata oluşursa konsola yazdırır
      print("Ekleme hatası: $e");
      rethrow;
    }
  }
}