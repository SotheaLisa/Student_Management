// import 'package:flutter/material.dart';

// import '../../../constants/app_colors.dart';
// import '../../../utils/date_helper.dart';
// import '../../../data/models/student.dart';
// import '../../../data/services/department_service.dart';
// import '../../../data/services/student_service.dart';
// import '../../shared/widgets/primary_button.dart';
// import '../widgets/student_avatar.dart';
// import 'student_form_screen.dart';

// class StudentDetailScreen extends StatefulWidget {
//   const StudentDetailScreen({required this.student, super.key});

//   final Student student;

//   @override
//   State<StudentDetailScreen> createState() => _StudentDetailScreenState();
// }

// class _StudentDetailScreenState extends State<StudentDetailScreen> {
//   late Student _student;

//   @override
//   void initState() {
//     super.initState();
//     _student = widget.student;
//   }

//   Future<void> _editStudent() async {
//     await Navigator.push<bool>(
//       context,
//       MaterialPageRoute(builder: (_) => StudentFormScreen(student: _student)),
//     );
//     final updated = StudentService.instance.findById(_student.id);
//     if (updated != null && mounted) setState(() => _student = updated);
//   }

//   Future<void> _deleteStudent() async {
//     final confirmed = await showDialog<bool>(
//       context: context,
//       builder: (dialogContext) => AlertDialog(
//         title: const Text('Delete student?'),
//         content: Text('Are you sure you want to delete ${_student.fullName}? This action cannot be undone.'),
//         actions: [
//           TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Cancel')),
//           TextButton(
//             onPressed: () => Navigator.pop(dialogContext, true),
//             child: const Text('Delete', style: TextStyle(color: AppColors.error)),
//           ),
//         ],
//       ),
//     );

//     if (confirmed == true && mounted) {
//       final messenger = ScaffoldMessenger.of(context);
//       StudentService.instance.deleteStudent(_student.id);
//       Navigator.pop(context);
//       messenger.showSnackBar(
//         const SnackBar(content: Text('Student deleted successfully.')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final department = DepartmentService.instance.findById(_student.departmentId);

//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         title: const Text('Student Details'),
//         flexibleSpace: Container(
//           decoration: const BoxDecoration(gradient: LinearGradient(colors: [AppColors.primary, AppColors.secondary])),
//         ),
//         actions: [
//           IconButton(onPressed: _editStudent, icon: const Icon(Icons.edit_outlined), tooltip: 'Edit student'),
//           const SizedBox(width: 4),
//         ],
//       ),
//       body: ListView(
//         padding: const EdgeInsets.all(20),
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
//             decoration: BoxDecoration(
//               color: AppColors.white,
//               borderRadius: BorderRadius.circular(18),
//               border: Border.all(color: AppColors.border),
//             ),
//             child: Column(
//               children: [
//                 StudentAvatar(student: _student, size: 76),
//                 const SizedBox(height: 12),
//                 Text(_student.fullName, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
//                 const SizedBox(height: 4),
//                 Text(_student.studentCode, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
//                 const SizedBox(height: 11),
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                   decoration: BoxDecoration(color: AppColors.lightBlue, borderRadius: BorderRadius.circular(8)),
//                   child: Text(department?.name ?? 'Unknown Department', style: const TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.w600)),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 18),
//           _InfoSection(
//             title: 'Personal Information',
//             rows: [
//               _InfoRow(label: 'Gender', value: _student.gender, icon: Icons.wc_outlined),
//               _InfoRow(label: 'Date of Birth', value: DateHelper.formatDate(_student.dateOfBirth), icon: Icons.calendar_today_outlined),
//             ],
//           ),
//           const SizedBox(height: 14),
//           _InfoSection(
//             title: 'Contact Information',
//             rows: [
//               _InfoRow(label: 'Email', value: _student.email, icon: Icons.email_outlined),
//               _InfoRow(label: 'Phone', value: _student.phone, icon: Icons.phone_outlined),
//             ],
//           ),
//           const SizedBox(height: 14),
//           _InfoSection(
//             title: 'Academic Information',
//             rows: [
//               _InfoRow(label: 'Student ID', value: _student.studentCode, icon: Icons.badge_outlined),
//               _InfoRow(label: 'Department', value: department?.name ?? 'Unknown', icon: Icons.account_balance_outlined),
//             ],
//           ),
//           const SizedBox(height: 24),
//           PrimaryButton(label: 'Edit Student', icon: Icons.edit_outlined, onPressed: _editStudent),
//           const SizedBox(height: 10),
//           OutlinedButton.icon(
//             onPressed: _deleteStudent,
//             icon: const Icon(Icons.delete_outline_rounded),
//             label: const Text('Delete Student'),
//             style: OutlinedButton.styleFrom(
//               foregroundColor: AppColors.error,
//               minimumSize: const Size(double.infinity, 48),
//               side: const BorderSide(color: Color(0xFFFECACA)),
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _InfoSection extends StatelessWidget {
//   const _InfoSection({required this.title, required this.rows});
//   final String title;
//   final List<_InfoRow> rows;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.border)),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
//           const SizedBox(height: 12),
//           ...rows.map((row) => Padding(
//                 padding: const EdgeInsets.only(bottom: 11),
//                 child: Row(
//                   children: [
//                     Icon(row.icon, size: 17, color: AppColors.textSecondary),
//                     const SizedBox(width: 10),
//                     Expanded(child: Text(row.label, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary))),
//                     const SizedBox(width: 8),
//                     Flexible(child: Text(row.value, textAlign: TextAlign.end, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600))),
//                   ],
//                 ),
//               )),
//         ],
//       ),
//     );
//   }
// }

// class _InfoRow {
//   const _InfoRow({required this.label, required this.value, required this.icon});
//   final String label;
//   final String value;
//   final IconData icon;
// }

import 'package:flutter/material.dart';

import '../../../utils/date_helper.dart';
import '../../../data/models/student.dart';
import '../../../data/services/department_service.dart';
import '../../../data/services/student_service.dart';
import '../../shared/widgets/primary_button.dart';
import '../widgets/student_avatar.dart';
import 'student_form_screen.dart';
import '../../../data/api_client.dart';
class StudentDetailScreen extends StatefulWidget {
  const StudentDetailScreen({
    required this.student,
    super.key,
  });

  final Student student;

  @override
  State<StudentDetailScreen> createState() =>
      _StudentDetailScreenState();
}

class _StudentDetailScreenState extends State<StudentDetailScreen> {
  late Student _student;

  static const Color _primary = Color(0xFF1765CC);
  static const Color _darkBlue = Color(0xFF12458F);
  static const Color _background = Color(0xFFF7F9FC);
  static const Color _textDark = Color(0xFF202B40);
  static const Color _textMuted = Color(0xFF778294);
  static const Color _border = Color(0xFFE4EAF2);

  @override
  void initState() {
    super.initState();
    _student = widget.student;
  }

  Future<void> _editStudent() async {
    await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => StudentFormScreen(student: _student),
      ),
    );

    final updated =
        StudentService.instance.findById(_student.id);

    if (updated != null && mounted) {
      setState(() => _student = updated);
    }
  }

  Future<void> _deleteStudent() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          title: const Text(
            'Delete student?',
            style: TextStyle(
              color: _textDark,
              fontWeight: FontWeight.w800,
            ),
          ),
          content: Text(
            'Are you sure you want to delete ${_student.fullName}? This action cannot be undone.',
            style: const TextStyle(
              color: _textMuted,
              height: 1.5,
            ),
          ),
          actionsPadding: const EdgeInsets.fromLTRB(
            16, 0, 16, 16,
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(dialogContext, false),
              child: const Text(
                'Cancel',
                style: TextStyle(color: _textMuted),
              ),
            ),
            TextButton(
              onPressed: () =>
                  Navigator.pop(dialogContext, true),
              child: const Text(
                'Delete',
                style: TextStyle(
                  color: Color(0xFFDC4545),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        );
      },
    );

        if (confirmed == true && mounted) {
      final messenger = ScaffoldMessenger.of(context);
      try {
        await StudentService.instance.deleteStudent(_student.id);
      } on ApiException catch (e) {
        messenger.showSnackBar(SnackBar(content: Text(e.message)));
        return;
      }
      if (!mounted) return;
      Navigator.pop(context);
      messenger.showSnackBar(
        const SnackBar(content: Text('Student deleted successfully.')),
      );
    }
  }

  Widget _header() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_darkBlue, _primary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(35),
          bottomRight: Radius.circular(35),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Material(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => Navigator.pop(context),
                      child: const SizedBox(
                        width: 42,
                        height: 42,
                        child: Icon(
                          Icons.arrow_back_rounded,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Text(
                      'Student Details',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Edit student',
                    onPressed: _editStudent,
                    icon: const Icon(
                      Icons.edit_outlined,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 56),
                child: Text(
                  'View student profile and information',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _profileCard(String departmentName) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 25,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: _primary.withValues(alpha: 0.18),
                width: 2,
              ),
            ),
            child: StudentAvatar(
              student: _student,
              size: 82,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            _student.fullName,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w900,
              color: _textDark,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            _student.studentCode,
            style: const TextStyle(
              fontSize: 13,
              color: _textMuted,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFEDF5FF),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.school_outlined,
                  color: _primary,
                  size: 16,
                ),
                const SizedBox(width: 7),
                Text(
                  departmentName,
                  style: const TextStyle(
                    color: _primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoSection({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required List<_InfoRow> rows,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 13,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 21,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: _textDark,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: _textMuted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Divider(color: _border, height: 1),
          const SizedBox(height: 8),
          ...rows.map(
            (row) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 11),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    row.icon,
                    size: 18,
                    color: _textMuted,
                  ),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Text(
                      row.label,
                      style: const TextStyle(
                        fontSize: 12,
                        color: _textMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Flexible(
                    flex: 2,
                    child: Text(
                      row.value,
                      textAlign: TextAlign.end,
                      style: const TextStyle(
                        fontSize: 12,
                        color: _textDark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final department =
        DepartmentService.instance.findById(_student.departmentId);

    final departmentName =
        department?.name ?? 'Unknown Department';

    return Scaffold(
      backgroundColor: _background,
      body: Column(
        children: [
          _header(),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                20, 22, 20, 24,
              ),
              children: [
                _profileCard(departmentName),

                const SizedBox(height: 20),

                _infoSection(
                  title: 'Personal Information',
                  subtitle: 'Student personal details',
                  icon: Icons.person_outline_rounded,
                  iconColor: _primary,
                  rows: [
                    _InfoRow(
                      label: 'Gender',
                      value: _student.gender,
                      icon: Icons.wc_outlined,
                    ),
                    _InfoRow(
                      label: 'Date of Birth',
                      value: DateHelper.formatDate(
                        _student.dateOfBirth,
                      ),
                      icon: Icons.calendar_month_outlined,
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                _infoSection(
                  title: 'Contact Information',
                  subtitle: 'Student contact details',
                  icon: Icons.contact_mail_outlined,
                  iconColor: const Color(0xFF13877B),
                  rows: [
                    _InfoRow(
                      label: 'Email',
                      value: _student.email,
                      icon: Icons.email_outlined,
                    ),
                    _InfoRow(
                      label: 'Phone',
                      value: _student.phone,
                      icon: Icons.phone_outlined,
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                _infoSection(
                  title: 'Academic Information',
                  subtitle: 'Student academic details',
                  icon: Icons.school_outlined,
                  iconColor: const Color(0xFF743DD1),
                  rows: [
                    _InfoRow(
                      label: 'Student ID',
                      value: _student.studentCode,
                      icon: Icons.badge_outlined,
                    ),
                    _InfoRow(
                      label: 'Department',
                      value: departmentName,
                      icon: Icons.apartment_outlined,
                    ),
                  ],
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),

          // Fixed bottom action area.
          Container(
            padding: EdgeInsets.fromLTRB(
              20,
              14,
              20,
              14 + MediaQuery.paddingOf(context).bottom,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              border: const Border(
                top: BorderSide(color: _border),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.025),
                  blurRadius: 12,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: PrimaryButton(
                    label: 'Edit Student',
                    icon: Icons.edit_outlined,
                    onPressed: _editStudent,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: OutlinedButton.icon(
                    onPressed: _deleteStudent,
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                      size: 19,
                    ),
                    label: const Text(
                      'Delete',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFDC4545),
                      minimumSize: const Size(
                        double.infinity,
                        48,
                      ),
                      side: const BorderSide(
                        color: Color(0xFFFECACA),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow {
  const _InfoRow({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;
}
