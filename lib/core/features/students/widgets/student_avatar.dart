
import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../data/models/student.dart';

class StudentAvatar extends StatelessWidget {
  const StudentAvatar({
    required this.student,
    this.size = 48,
    super.key,
  });

  final Student student;
  final double size;

  @override
  Widget build(BuildContext context) {
    final isFemale = student.gender == 'Female';

    final background =
        isFemale ? AppColors.lightPurple : AppColors.lightBlue;

    final foreground =
        isFemale ? const Color(0xFF805AD5) : AppColors.primary;

    final initials = student.fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2)
        .map((part) => part[0].toUpperCase())
        .join();

    return Container(
      height: size,
      width: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        shape: BoxShape.circle,
      ),
      child: Text(
        initials.isEmpty ? '?' : initials,
        style: TextStyle(
          color: foreground,
          fontWeight: FontWeight.w700,
          fontSize: size * 0.30,
        ),
      ),
    );
  }
}
