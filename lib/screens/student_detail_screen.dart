// lib/screens/student_detail_screen.dart

import 'package:flutter/material.dart';
import '../models/student.dart'; // Import model Student

class StudentDetailScreen extends StatelessWidget {
  final Student student;

  const StudentDetailScreen({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Profil')),
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 60.0,
                backgroundColor: Colors.blueAccent,
                child: Text(
                  student.avatarText,
                  style: const TextStyle(
                    fontSize: 40.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24.0),
            Center(
              child: Text(
                student.name,
                style: const TextStyle(
                  fontSize: 28.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8.0),
            Center(
              child: Text(
                'NIM: ${student.nim}',
                style: TextStyle(fontSize: 18.0, color: Colors.grey[700]),
              ),
            ),
            const SizedBox(height: 4.0),
            Center(
              child: Text(
                'Program Studi: ${student.programStudi}',
                style: TextStyle(fontSize: 18.0, color: Colors.grey[700]),
              ),
            ),
            const SizedBox(height: 32.0),
            const Text(
              'Deskripsi Lengkap:',
              style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8.0),
            Card(
              elevation: 2.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  student.description,
                  style: const TextStyle(fontSize: 16.0),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
