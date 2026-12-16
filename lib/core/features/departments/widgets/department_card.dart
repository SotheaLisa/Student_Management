import 'package:flutter/material.dart';
import '../../../constants/app_colors.dart';

class DepartmentCard extends StatelessWidget {
  const DepartmentCard({super.key, required this.name, this.studentCount = 0, this.onTap});

  final String name;
  final int studentCount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          onTap: onTap,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          leading: Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.lightBlue,
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(Icons.apartment_rounded, color: AppColors.primary),
          ),
          title: Text(name, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
          subtitle: Text('$studentCount students', style: const TextStyle(color: AppColors.textSecondary)),
          trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.primary),
        ),
      );
}
