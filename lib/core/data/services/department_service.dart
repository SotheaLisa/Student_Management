import 'package:flutter/foundation.dart';

import '../models/department.dart';

/// Local sample data. Replace with API calls when the backend is ready.
class DepartmentService extends ChangeNotifier {
  DepartmentService._();

  static final DepartmentService instance = DepartmentService._();

  final List<Department> _departments = [
    const Department(id: 1, code: 'CS', name: 'Computer Science', description: 'Programming, algorithms and software.'),
    const Department(id: 2, code: 'IT', name: 'Information Technology', description: 'Networks, systems and support.'),
    const Department(id: 3, code: 'BA', name: 'Business Administration', description: 'Management, marketing and finance.'),
    const Department(id: 4, code: 'ENG', name: 'English Literature', description: 'Language, writing and translation.'),
    const Department(id: 5, code: 'CE', name: 'Civil Engineering', description: 'Design and construction of infrastructure.'),
  ];

  List<Department> get departments => List.unmodifiable(_departments);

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

  void addDepartment({required String code, required String name, required String description}) {
    final nextId = _departments.fold<int>(0, (max, d) => d.id > max ? d.id : max) + 1;
    _departments.add(Department(
      id: nextId,
      code: code.trim().toUpperCase(),
      name: name.trim(),
      description: description.trim(),
    ));
    notifyListeners();
  }
}