import 'package:flutter/foundation.dart';

import '../api_client.dart';
import '../models/department.dart';

/// Departments are loaded from the Laravel API and kept in memory for the screens.
class DepartmentService extends ChangeNotifier {
  DepartmentService._();

  static final DepartmentService instance = DepartmentService._();

  List<Department> _departments = [];
  bool isLoading = false;
  String? error;

  List<Department> get departments => List.unmodifiable(_departments);

  Future<void> load() async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      final rows = await ApiClient.getList('/departments');
      _departments = rows.map(Department.fromJson).toList();
    } on ApiException catch (e) {
      error = e.message;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Department? findById(int id) {
    for (final department in _departments) {
      if (department.id == id) return department;
    }
    return null;
  }

  bool codeExists(String code) =>
      _departments.any((d) => d.code.toLowerCase() == code.trim().toLowerCase());

  bool nameExists(String name) =>
      _departments.any((d) => d.name.toLowerCase() == name.trim().toLowerCase());

  Future<void> addDepartment({required String code, required String name, required String description}) async {
    await ApiClient.post('/departments', {
      'code': code.trim().toUpperCase(),
      'name': name.trim(),
      'description': description.trim(),
    });
    await load();
  }
}
