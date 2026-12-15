import 'package:flutter/foundation.dart';

import '../models/student.dart';

/// Local in-memory data for the UI demonstration.
/// Replace these methods with API calls when the Laravel backend is ready.
class StudentService extends ChangeNotifier {
  StudentService._();

  static final StudentService instance = StudentService._();

  final List<Student> _students = [
    Student(
      id: 1,
      studentCode: 'STU001',
      fullName: 'Dara Sok',
      gender: 'Male',
      dateOfBirth: DateTime(2004, 5, 19),
      email: 'dara.sok@example.com',
      phone: '012 345 678',
      departmentId: 1,
      createdAt: DateTime(2026, 11, 2),
    ),
    Student(
      id: 2,
      studentCode: 'STU002',
      fullName: 'Sreypov Chan',
      gender: 'Female',
      dateOfBirth: DateTime(2005, 2, 12),
      email: 'sreypov.chan@example.com',
      phone: '096 222 3344',
      departmentId: 2,
      createdAt: DateTime(2026, 11, 5),
    ),
    Student(
      id: 3,
      studentCode: 'STU003',
      fullName: 'Vicheka Lim',
      gender: 'Female',
      dateOfBirth: DateTime(2004, 9, 3),
      email: 'vicheka.lim@example.com',
      phone: '010 456 789',
      departmentId: 1,
      createdAt: DateTime(2026, 11, 8),
    ),
    Student(
      id: 4,
      studentCode: 'STU004',
      fullName: 'Sophea Kim',
      gender: 'Male',
      dateOfBirth: DateTime(2003, 12, 21),
      email: 'sophea.kim@example.com',
      phone: '088 123 4567',
      departmentId: 3,
      createdAt: DateTime(2026, 11, 12),
    ),
    Student(
      id: 5,
      studentCode: 'STU005',
      fullName: 'Malis Heng',
      gender: 'Female',
      dateOfBirth: DateTime(2005, 7, 8),
      email: 'malis.heng@example.com',
      phone: '097 555 1234',
      departmentId: 4,
      createdAt: DateTime(2026, 11, 15),
    ),
    Student(
      id: 6,
      studentCode: 'STU006',
      fullName: 'Rithy Chea',
      gender: 'Male',
      dateOfBirth: DateTime(2004, 3, 27),
      email: 'rithy.chea@example.com',
      phone: '015 888 222',
      departmentId: 5,
      createdAt: DateTime(2026, 11, 18),
    ),
  ];

  int _nextId = 7;

  List<Student> get students => List.unmodifiable(_students);

  int get totalStudents => _students.length;
  int get maleCount => _students.where((student) => student.gender == 'Male').length;
  int get femaleCount => _students.where((student) => student.gender == 'Female').length;

  List<Student> get recentStudents {
    final result = [..._students]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return result.take(4).toList();
  }

  Student? findById(int id) {
    for (final student in _students) {
      if (student.id == id) return student;
    }
    return null;
  }

  bool studentCodeExists(String code, {int? exceptId}) {
    return _students.any(
      (student) => student.studentCode.toLowerCase() == code.toLowerCase() &&
          student.id != exceptId,
    );
  }

  void addStudent({
    required String studentCode,
    required String fullName,
    required String gender,
    required DateTime dateOfBirth,
    required String email,
    required String phone,
    required int departmentId,
  }) {
    _students.insert(
      0,
      Student(
        id: _nextId++,
        studentCode: studentCode.trim(),
        fullName: fullName.trim(),
        gender: gender,
        dateOfBirth: dateOfBirth,
        email: email.trim(),
        phone: phone.trim(),
        departmentId: departmentId,
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void updateStudent({
    required int id,
    required String studentCode,
    required String fullName,
    required String gender,
    required DateTime dateOfBirth,
    required String email,
    required String phone,
    required int departmentId,
  }) {
    final index = _students.indexWhere((student) => student.id == id);
    if (index == -1) return;

    _students[index] = _students[index].copyWith(
      studentCode: studentCode.trim(),
      fullName: fullName.trim(),
      gender: gender,
      dateOfBirth: dateOfBirth,
      email: email.trim(),
      phone: phone.trim(),
      departmentId: departmentId,
    );
    notifyListeners();
  }

  void deleteStudent(int id) {
    _students.removeWhere((student) => student.id == id);
    notifyListeners();
  }
}
