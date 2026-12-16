import 'package:flutter/material.dart';
import '../../../constants/app_colors.dart';
import 'student_avatar.dart';

class StudentCard extends StatelessWidget {
  const StudentCard({super.key, required this.name, required this.studentId, this.department, this.email, this.onTap});

  final String name;
  final String studentId;
  final String? department;
  final String? email;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          onTap: onTap,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          leading: StudentAvatar(name: name),
          title: Text(name, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
          subtitle: Text(
            [studentId, if (department != null) department!, if (email != null) email!].join(' • '),
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
          trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.primary),
        ),
      );
}
