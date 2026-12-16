import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../../data/models/student.dart';
import '../../../data/services/department_service.dart';
import '../../../data/services/student_service.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/main_app_bar.dart';
import '../widgets/student_card.dart';
import '../widgets/student_filter.dart';
import '../widgets/student_search.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({
    required this.onStudentTap,
    super.key,
  });

  final ValueChanged<Student> onStudentTap;

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchText = '';
  String _selectedDepartment = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final departmentNames = [
      'All',
      ...DepartmentService.instance.departments.map((department) => department.code),
    ];

    return AnimatedBuilder(
      animation: StudentService.instance,
      builder: (context, _) {
        final students = StudentService.instance.students.where((student) {
          final department = DepartmentService.instance.findById(student.departmentId);
          final matchesSearch = student.fullName.toLowerCase().contains(_searchText.toLowerCase()) ||
              student.studentCode.toLowerCase().contains(_searchText.toLowerCase());
          final matchesDepartment = _selectedDepartment == 'All' || department?.code == _selectedDepartment;
          return matchesSearch && matchesDepartment;
        }).toList();

        return Column(
          children: [
            const MainAppBar(title: 'Students', subtitle: 'Manage all student records'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
                children: [
                  StudentSearch(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _searchText = value),
                  ),
                  const SizedBox(height: 17),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Departments', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                      Text('${students.length} students', style: const TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StudentFilter(
                    options: departmentNames,
                    selected: _selectedDepartment,
                    onSelected: (value) => setState(() => _selectedDepartment = value),
                  ),
                  const SizedBox(height: 18),
                  if (students.isEmpty)
                    const EmptyState(
                      title: AppStrings.noStudents,
                      description: 'Try another search or department filter.',
                    )
                  else
                    ...students.map(
                      (student) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: StudentCard(
                          student: student,
                          onTap: () => widget.onStudentTap(student),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
