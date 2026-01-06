import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart'; // 1. Bunu ekle
import 'home_page.dart';

Future<void> main() async { // 2. Future ve async ekle
  // Flutter motorunu başlat (Supabase için şart)
  WidgetsFlutterBinding.ensureInitialized();

  // 3. Supabase'i Başlat
  await Supabase.initialize(
    url: 'https://yitxcrpfhrclnpliqmwr.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InlpdHhjcnBmaHJjbG5wbGlxbXdyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njc0NjYxODIsImV4cCI6MjA4MzA0MjE4Mn0.nYsR7KWtRHrC-VLgyHPAfoi5UotebBITP1c4-YBb4Uo',
  );

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Color(0xFF6A1B9A),
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Color(0xFF6A1B9A),
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}