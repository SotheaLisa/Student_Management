
// import 'package:flutter/material.dart';

// import '../../../constants/app_colors.dart';
// import '../../../data/models/student.dart';
// import '../../../data/services/department_service.dart';
// import 'student_avatar.dart';

// class StudentCard extends StatelessWidget {
//   const StudentCard({
//     required this.student,
//     required this.onTap,
//     super.key,
//   });

//   final Student student;
//   final VoidCallback onTap;

//   @override
//   Widget build(BuildContext context) {
//     final department =
//         DepartmentService.instance.findById(student.departmentId);

//     return Material(
//       color: AppColors.white,
//       borderRadius: BorderRadius.circular(16),
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(16),
//         child: Container(
//           padding: const EdgeInsets.all(14),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(color: AppColors.border),
//           ),
//           child: Row(
//             children: [
//               StudentAvatar(student: student, size: 48),

//               const SizedBox(width: 12),

//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       student.fullName,
//                       style: const TextStyle(
//                         fontSize: 13,
//                         fontWeight: FontWeight.w700,
//                         color: AppColors.textPrimary,
//                       ),
//                     ),

//                     const SizedBox(height: 3),

//                     Text(
//                       student.studentCode,
//                       style: const TextStyle(
//                         color: AppColors.textSecondary,
//                         fontSize: 10,
//                       ),
//                     ),

//                     const SizedBox(height: 6),

//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 8,
//                         vertical: 4,
//                       ),
//                       decoration: BoxDecoration(
//                         color: AppColors.lightBlue,
//                         borderRadius: BorderRadius.circular(6),
//                       ),
//                       child: Text(
//                         department?.name ?? 'Unknown Department',
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         style: const TextStyle(
//                           color: AppColors.primary,
//                           fontSize: 9,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(width: 6),

//               const Icon(
//                 Icons.chevron_right_rounded,
//                 color: AppColors.textSecondary,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../../../data/models/student.dart';
import '../../../data/services/department_service.dart';
import 'student_avatar.dart';

class StudentCard extends StatelessWidget {
  const StudentCard({
    required this.student,
    required this.onTap,
    super.key,
  });

  final Student student;
  final VoidCallback onTap;

  static const Color _primary = Color(0xFF1765CC);
  static const Color _textDark = Color(0xFF202B40);
  static const Color _textMuted = Color(0xFF778294);
  static const Color _border = Color(0xFFE4EAF2);

  @override
  Widget build(BuildContext context) {
    final department =
        DepartmentService.instance.findById(student.departmentId);

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 17,
            vertical: 19,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: _border),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.035),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              // Student avatar.
              StudentAvatar(
                student: student,
                size: 62,
              ),

              const SizedBox(width: 15),

              // Student information.
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student.fullName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: _textDark,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      student.studentCode,
                      style: const TextStyle(
                        fontSize: 12,
                        color: _textMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 9),

                    // Department badge.
                    Container(
                      constraints: const BoxConstraints(
                        maxWidth: 220,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEDF5FF),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Text(
                        department?.name ?? 'Unknown Department',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _primary,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Navigation indicator.
              const Icon(
                Icons.chevron_right_rounded,
                size: 28,
                color: _textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
