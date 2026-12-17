// import 'package:flutter/material.dart';

// import '../../../constants/app_colors.dart';
// import '../../../constants/app_strings.dart';
// import '../../../data/models/student.dart';
// import '../../../data/services/department_service.dart';
// import '../../../data/services/student_service.dart';
// import '../../shared/widgets/empty_state.dart';
// import '../../shared/widgets/main_app_bar.dart';
// import '../widgets/student_card.dart';
// import '../widgets/student_filter.dart';
// import '../widgets/student_search.dart';

// class StudentListScreen extends StatefulWidget {
//   const StudentListScreen({
//     required this.onStudentTap,
//     super.key,
//   });

//   final ValueChanged<Student> onStudentTap;

//   @override
//   State<StudentListScreen> createState() => _StudentListScreenState();
// }

// class _StudentListScreenState extends State<StudentListScreen> {
//   final TextEditingController _searchController = TextEditingController();
//   String _searchText = '';
//   String _selectedDepartment = 'All';

//   @override
//   void dispose() {
//     _searchController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final departmentNames = [
//       'All',
//       ...DepartmentService.instance.departments.map((department) => department.code),
//     ];

//     return AnimatedBuilder(
//       animation: StudentService.instance,
//       builder: (context, _) {
//         final students = StudentService.instance.students.where((student) {
//           final department = DepartmentService.instance.findById(student.departmentId);
//           final matchesSearch = student.fullName.toLowerCase().contains(_searchText.toLowerCase()) ||
//               student.studentCode.toLowerCase().contains(_searchText.toLowerCase());
//           final matchesDepartment = _selectedDepartment == 'All' || department?.code == _selectedDepartment;
//           return matchesSearch && matchesDepartment;
//         }).toList();

//         return Column(
//           children: [
//             const MainAppBar(title: 'Students', subtitle: 'Manage all student records'),
//             Expanded(
//               child: ListView(
//                 padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
//                 children: [
//                   StudentSearch(
//                     controller: _searchController,
//                     onChanged: (value) => setState(() => _searchText = value),
//                   ),
//                   const SizedBox(height: 17),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Text('Departments', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
//                       Text('${students.length} students', style: const TextStyle(fontSize: 10, color: AppColors.textSecondary)),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   StudentFilter(
//                     options: departmentNames,
//                     selected: _selectedDepartment,
//                     onSelected: (value) => setState(() => _selectedDepartment = value),
//                   ),
//                   const SizedBox(height: 18),
//                   if (students.isEmpty)
//                     const EmptyState(
//                       title: AppStrings.noStudents,
//                       description: 'Try another search or department filter.',
//                     )
//                   else
//                     ...students.map(
//                       (student) => Padding(
//                         padding: const EdgeInsets.only(bottom: 10),
//                         child: StudentCard(
//                           student: student,
//                           onTap: () => widget.onStudentTap(student),
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }


import 'package:flutter/material.dart';

import '../../../constants/app_strings.dart';
import '../../../data/models/student.dart';
import '../../../data/services/department_service.dart';
import '../../../data/services/student_service.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/screen_header.dart';
import '../widgets/student_card.dart';
import '../widgets/student_filter.dart';
import '../widgets/student_search.dart';
import 'student_detail_screen.dart';
import 'student_form_screen.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({
    this.onStudentTap,
    this.initialDepartment = 'All',
    super.key,
  });

  final ValueChanged<Student>? onStudentTap;
  final String initialDepartment;

  @override
  State<StudentListScreen> createState() =>
      _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  final TextEditingController _searchController =
      TextEditingController();

  String _searchText = '';

  late String _selectedDepartment = widget.initialDepartment;

  static const Color _primary = Color(0xFF1765CC);
  static const Color _background = Color(0xFFF7F9FC);
  static const Color _textDark = Color(0xFF202B40);
  static const Color _textMuted = Color(0xFF778294);

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openDetails(Student student) {
    if (widget.onStudentTap != null) {
      widget.onStudentTap!(student);
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StudentDetailScreen(
          student: student,
        ),
      ),
    );
  }

  void _addStudent() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const StudentFormScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final departmentNames = [
      'All',
      ...DepartmentService.instance.departments
          .map((department) => department.code),
    ];

    return AnimatedBuilder(
      animation: StudentService.instance,
      builder: (context, _) {
        final students = StudentService.instance.students.where(
          (student) {
            final department = DepartmentService.instance
                .findById(student.departmentId);

            final matchesSearch =
                student.fullName.toLowerCase().contains(
                      _searchText.toLowerCase(),
                    ) ||
                student.studentCode.toLowerCase().contains(
                      _searchText.toLowerCase(),
                    );

            final matchesDepartment =
                _selectedDepartment == 'All' ||
                department?.code == _selectedDepartment;

            return matchesSearch && matchesDepartment;
          },
        ).toList();

        return Scaffold(
          backgroundColor: _background,
          body: Column(
            children: [
              ScreenHeader(
                title: 'Students',
                subtitle: 'Manage all student records',
              ),

              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(
                    20,
                    22,
                    20,
                    100,
                  ),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  children: [
                    StudentSearch(
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() {
                          _searchText = value;
                        });
                      },
                    ),

                    const SizedBox(height: 23),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Departments',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: _textDark,
                          ),
                        ),

                        Text(
                          '${students.length} students',
                          style: const TextStyle(
                            fontSize: 12,
                            color: _textMuted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    StudentFilter(
                      options: departmentNames,
                      selected: _selectedDepartment,
                      onSelected: (value) {
                        setState(() {
                          _selectedDepartment = value;
                        });
                      },
                    ),

                    const SizedBox(height: 22),

                    if (students.isEmpty)
                      const EmptyState(
                        title: AppStrings.noStudents,
                        description:
                            'Try another search or department filter.',
                      )
                    else
                      ...students.map(
                        (student) => Padding(
                          padding: const EdgeInsets.only(
                            bottom: 15,
                          ),
                          child: StudentCard(
                            student: student,
                            onTap: () =>
                                _openDetails(student),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),

          floatingActionButton: FloatingActionButton(
            heroTag: null,
            tooltip: 'Add student',
            backgroundColor: _primary,
            foregroundColor: Colors.white,
            elevation: 5,
            onPressed: _addStudent,
            child: const Icon(
              Icons.add_rounded,
              size: 30,
            ),
          ),
        );
      },
    );
  }
}
