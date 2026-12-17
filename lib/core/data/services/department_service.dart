import '../models/department.dart';

/// Local sample data. Replace with API calls when the backend is ready.
class DepartmentService {
  DepartmentService._();

  static final DepartmentService instance = DepartmentService._();

  final List<Department> _departments = const [
    Department(id: 1, code: 'CS', name: 'Computer Science', description: 'Programming, algorithms and software.'),
    Department(id: 2, code: 'IT', name: 'Information Technology', description: 'Networks, systems and support.'),
    Department(id: 3, code: 'BA', name: 'Business Administration', description: 'Management, marketing and finance.'),
    Department(id: 4, code: 'ENG', name: 'English Literature', description: 'Language, writing and translation.'),
    Department(id: 5, code: 'CE', name: 'Civil Engineering', description: 'Design and construction of infrastructure.'),
  ];

  List<Department> get departments => List.unmodifiable(_departments);

  Department? findById(int id) {
    for (final department in _departments) {
      if (department.id == id) return department;
    }
    return null;
  }
}