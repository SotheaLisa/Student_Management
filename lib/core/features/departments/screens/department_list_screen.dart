import 'package:flutter/material.dart';
import 'department_form_screen.dart';
import '../../../constants/app_colors.dart';
import '../../../data/models/department.dart';
import '../../../data/services/department_service.dart';
import '../../../data/services/student_service.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/screen_header.dart';
import '../../students/screens/student_list_screen.dart';

const _accents = [
  Color(0xFF1565D8),
  Color(0xFF6D28D9),
  Color(0xFF0F766E),
  Color(0xFFC2410C),
  Color(0xFFBE185D),
];

class DepartmentListScreen extends StatelessWidget {
  const DepartmentListScreen({super.key});

  void _showStudents(BuildContext context, Department department) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StudentListScreen(initialDepartment: department.code),
      ),
    );
  }

  void _createDepartment(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const DepartmentFormScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Rebuilds when departments or students are added, edited or deleted.
    return AnimatedBuilder(
      animation: Listenable.merge([DepartmentService.instance, StudentService.instance]),
      builder: (context, _) {
        final departments = DepartmentService.instance.departments;

        return Scaffold(
          backgroundColor: AppColors.background,
                    floatingActionButton: FloatingActionButton(
            heroTag: null,
            tooltip: 'Create department',
            onPressed: () => _createDepartment(context),
            child: const Icon(Icons.add),
          ),
          body: Column(
            children: [
              ScreenHeader(
                title: 'Departments',
                subtitle: '${departments.length} departments available',
              ),
              Expanded(
                child: departments.isEmpty
                    ? const EmptyState(
                        title: 'No departments yet',
                        message: 'Tap Create to add your first department.',
                        icon: Icons.apartment_outlined,
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 88),
                        itemCount: departments.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final department = departments[index];
                          final count = StudentService.instance.students
                              .where((student) => student.departmentId == department.id)
                              .length;
                          return _DepartmentTile(
                            name: department.name,
                            code: department.code,
                            count: count,
                            color: _accents[index % _accents.length],
                            onTap: () => _showStudents(context, department),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DepartmentTile extends StatelessWidget {
  const _DepartmentTile({
    required this.name,
    required this.code,
    required this.count,
    required this.color,
    required this.onTap,
  });

  final String name;
  final String code;
  final int count;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 16, offset: const Offset(0, 6)),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 54,
                  height: 54,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
                  child: Text(
                    code,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14, letterSpacing: 0.3),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        count == 1 ? '1 student' : '$count students',
                        style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10)),
                  child: Icon(Icons.arrow_forward_ios_rounded, size: 14, color: color),
                ),
              ],
            ),
          ),
        ),
      );
}