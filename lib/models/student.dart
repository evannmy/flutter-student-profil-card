// lib/models/student.dart

class Student {
  final String name;
  final String nim;
  final String programStudi;
  final String avatarText; // Inisial untuk CircleAvatar
  final String description; // Deskripsi lengkap

  Student({
    required this.name,
    required this.nim,
    required this.programStudi,
    required this.avatarText,
    required this.description,
  });
}
