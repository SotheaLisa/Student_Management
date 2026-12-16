import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../utils/date_helper.dart';
import '../../../data/models/student.dart';
import '../../../data/services/department_service.dart';
import '../../../data/services/student_service.dart';
import '../../shared/widgets/primary_button.dart';
import '../widgets/student_avatar.dart';
import 'student_form_screen.dart';

class StudentDetailScreen extends StatefulWidget {
  const StudentDetailScreen({required this.student, super.key});

  final Student student;

  @override
  State<StudentDetailScreen> createState() => _StudentDetailScreenState();
}

class _StudentDetailScreenState extends State<StudentDetailScreen> {
  late Student _student;

  @override
  void initState() {
    super.initState();
    _student = widget.student;
  }

  Future<void> _editStudent() async {
    await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => StudentFormScreen(student: _student)),
    );
    final updated = StudentService.instance.findById(_student.id);
    if (updated != null && mounted) setState(() => _student = updated);
  }

  Future<void> _deleteStudent() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete student?'),
        content: Text('Are you sure you want to delete ${_student.fullName}? This action cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      final messenger = ScaffoldMessenger.of(context);
      StudentService.instance.deleteStudent(_student.id);
      Navigator.pop(context);
      messenger.showSnackBar(
        const SnackBar(content: Text('Student deleted successfully.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final department = DepartmentService.instance.findById(_student.departmentId);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Student Details'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: LinearGradient(colors: [AppColors.primary, AppColors.secondary])),
        ),
        actions: [
          IconButton(onPressed: _editStudent, icon: const Icon(Icons.edit_outlined), tooltip: 'Edit student'),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                StudentAvatar(student: _student, size: 76),
                const SizedBox(height: 12),
                Text(_student.fullName, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(_student.studentCode, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                const SizedBox(height: 11),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: AppColors.lightBlue, borderRadius: BorderRadius.circular(8)),
                  child: Text(department?.name ?? 'Unknown Department', style: const TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _InfoSection(
            title: 'Personal Information',
            rows: [
              _InfoRow(label: 'Gender', value: _student.gender, icon: Icons.wc_outlined),
              _InfoRow(label: 'Date of Birth', value: DateHelper.formatDate(_student.dateOfBirth), icon: Icons.calendar_today_outlined),
            ],
          ),
          const SizedBox(height: 14),
          _InfoSection(
            title: 'Contact Information',
            rows: [
              _InfoRow(label: 'Email', value: _student.email, icon: Icons.email_outlined),
              _InfoRow(label: 'Phone', value: _student.phone, icon: Icons.phone_outlined),
            ],
          ),
          const SizedBox(height: 14),
          _InfoSection(
            title: 'Academic Information',
            rows: [
              _InfoRow(label: 'Student ID', value: _student.studentCode, icon: Icons.badge_outlined),
              _InfoRow(label: 'Department', value: department?.name ?? 'Unknown', icon: Icons.account_balance_outlined),
            ],
          ),
          const SizedBox(height: 24),
          PrimaryButton(label: 'Edit Student', icon: Icons.edit_outlined, onPressed: _editStudent),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: _deleteStudent,
            icon: const Icon(Icons.delete_outline_rounded),
            label: const Text('Delete Student'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.error,
              minimumSize: const Size(double.infinity, 48),
              side: const BorderSide(color: Color(0xFFFECACA)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoSection extends StatelessWidget {
  const _InfoSection({required this.title, required this.rows});
  final String title;
  final List<_InfoRow> rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          ...rows.map((row) => Padding(
                padding: const EdgeInsets.only(bottom: 11),
                child: Row(
                  children: [
                    Icon(row.icon, size: 17, color: AppColors.textSecondary),
                    const SizedBox(width: 10),
                    Expanded(child: Text(row.label, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary))),
                    const SizedBox(width: 8),
                    Flexible(child: Text(row.value, textAlign: TextAlign.end, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600))),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

class _InfoRow {
  const _InfoRow({required this.label, required this.value, required this.icon});
  final String label;
  final String value;
  final IconData icon;
}
