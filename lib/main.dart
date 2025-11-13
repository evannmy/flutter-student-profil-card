// lib/main.dart

import 'package:flutter/material.dart';
import 'screens/student_list_screen.dart'; // Import layar daftar

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Daftar Mahasiswa',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      // Layar utama aplikasi sekarang adalah StudentListScreen
      home: StudentListScreen(),
    );
  }
}
