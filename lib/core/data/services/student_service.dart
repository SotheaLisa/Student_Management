import 'package:flutter/foundation.dart';

import '../api_client.dart';
import '../models/student.dart';

/// Students are loaded from the Laravel API and kept in memory for the screens.
class StudentService extends ChangeNotifier {
  StudentService._();

  static final StudentService instance = StudentService._();

  List<Student> _students = [];
  bool isLoading = false;
  String? error;

  List<Student> get students => List.unmodifiable(_students);

  int get totalStudents => _students.length;
  int get maleCount => _students.where((s) => s.gender == 'Male').length;
  int get femaleCount => _students.where((s) => s.gender == 'Female').length;

  List<Student> get recentStudents {
    final result = [..._students]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return result.take(4).toList();
  }

  Future<void> load() async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      final rows = await ApiClient.getList('/students');
      _students = rows.map(Student.fromJson).toList();
    } on ApiException catch (e) {
      error = e.message;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Student? findById(int id) {
    for (final student in _students) {
      if (student.id == id) return student;
    }
    return null;
  }

  bool studentCodeExists(String code, {int? exceptId}) => _students.any(
        (s) => s.studentCode.toLowerCase() == code.toLowerCase() && s.id != exceptId,
      );

  // These throw ApiException when the server rejects the request.
  Future<void> addStudent({
    required String studentCode,
    required String fullName,
    required String gender,
    required DateTime dateOfBirth,
    required String email,
    required String phone,
    required int departmentId,
  }) async {
    await ApiClient.post('/students', _body(studentCode, fullName, gender, dateOfBirth, email, phone, departmentId));
    await load();
  }

  Future<void> updateStudent({
    required int id,
    required String studentCode,
    required String fullName,
    required String gender,
    required DateTime dateOfBirth,
    required String email,
    required String phone,
    required int departmentId,
  }) async {
    await ApiClient.put('/students/$id', _body(studentCode, fullName, gender, dateOfBirth, email, phone, departmentId));
    await load();
  }

  Future<void> deleteStudent(int id) async {
    await ApiClient.delete('/students/$id');
    await load();
  }

  /// Field names must match the validation rules in the Laravel StudentController.
  Map<String, dynamic> _body(String code, String name, String gender, DateTime dob, String email, String phone, int departmentId) {
    String two(int n) => n.toString().padLeft(2, '0');
    return {
      'studentCode': code.trim(),
      'fullName': name.trim(),
      'gender': gender,
      'dateOfBirth': '${dob.year}-${two(dob.month)}-${two(dob.day)}',
      'email': email.trim(),
      'phone': phone.trim(),
      'departmentId': departmentId,
    };
  }
}
