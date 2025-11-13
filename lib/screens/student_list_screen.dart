// lib/screens/student_list_screen.dart

import 'package:flutter/material.dart';
import '../models/student.dart'; // Import model
import 'student_detail_screen.dart'; // Import layar detail

class StudentListScreen extends StatelessWidget {
  StudentListScreen({super.key});

  // Data dummy untuk beberapa mahasiswa
  final List<Student> students = [
    Student(
      name: 'Ahmad Budiman',
      nim: '2201010567',
      programStudi: 'Sistem Informasi',
      avatarText: 'AB',
      description:
          'Ahmad Budiman adalah mahasiswa aktif di bidang Sistem Informasi...',
    ),
    Student(
      name: 'Dewi Sartika',
      nim: '2201010568',
      programStudi: 'Teknik Informatika',
      avatarText: 'DS',
      description:
          'Dewi Sartika memiliki passion dalam desain grafis dan UX...',
    ),
    Student(
      name: 'Candra Wijaya',
      nim: '2201010569',
      programStudi: 'Desain Komunikasi Visual',
      avatarText: 'CW',
      description: 'Candra Wijaya adalah seniman digital berbakat...',
    ),
    Student(
      name: 'Siti Aminah',
      nim: '2201010570',
      programStudi: 'Manajemen',
      avatarText: 'SA',
      description: 'Siti Aminah adalah calon manajer masa depan...',
    ),
    Student(
      name: 'Rudi Susanto',
      nim: '2201010571',
      programStudi: 'Akuntansi',
      avatarText: 'RS',
      description: 'Rudi Susanto adalah seorang mahasiswa yang teliti...',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Mahasiswa')),
      backgroundColor: Colors.grey[100],
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Card(
              elevation: 3.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () {
                  // Transisi ke halaman detail ketika kartu ditekan
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          StudentDetailScreen(student: student),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Foto Profil (CircleAvatar)
                      CircleAvatar(
                        radius: 30.0,
                        backgroundColor: Colors.blueGrey[100],
                        child: Text(
                          student.avatarText,
                          style: TextStyle(
                            color: Colors.blueGrey[700],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16.0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              student.name,
                              style: const TextStyle(
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4.0),
                            Text(
                              student.nim,
                              style: TextStyle(
                                fontSize: 14.0,
                                color: Colors.grey[700],
                              ),
                            ),
                            const SizedBox(height: 2.0),
                            Text(
                              student.programStudi,
                              style: TextStyle(
                                fontSize: 14.0,
                                color: Colors.grey[700],
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Tombol Aksi (Lihat Detail)
                      TextButton(
                        onPressed: () {
                          // Aksi ini juga akan menavigasi ke detail
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  StudentDetailScreen(student: student),
                            ),
                          );
                        },
                        child: const Text('LIHAT DETAIL'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
