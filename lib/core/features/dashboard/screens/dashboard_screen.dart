// import 'package:flutter/material.dart';

// import '../widgets/dashboard_header.dart';
// import '../../students/screens/student_list_screen.dart';
// import '../../departments/screens/department_list_screen.dart';
// import '../../profile/screens/profile_screen.dart';

// class DashboardScreen extends StatelessWidget {
//   const DashboardScreen({super.key});

//   static const Color _primaryBlue = Color(0xFF1769D2);
//   static const Color _lightBlue = Color(0xFFEAF3FF);
//   static const Color _darkNavy = Color(0xFF14213D);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Student Management'),
//         centerTitle: true,
//         backgroundColor: Colors.white,
//         foregroundColor: _primaryBlue,
//         elevation: 0,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const DashboardHeader(),
//             const SizedBox(height: 24),
//             const _SectionHeading(title: 'Overview'),
//             const SizedBox(height: 14),
//             const Row(
//               children: [
//                 Expanded(
//                   child: _OverviewCard(
//                     count: '120',
//                     label: 'Students',
//                     icon: Icons.groups_rounded,
//                   ),
//                 ),
//                 SizedBox(width: 12),
//                 Expanded(
//                   child: _OverviewCard(
//                     count: '4',
//                     label: 'Departments',
//                     icon: Icons.account_balance_rounded,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 26),
//             const _SectionHeading(title: 'System Modules'),
//             const SizedBox(height: 14),

//             // Navigate to the team's existing Students page.
//             _ModuleCard(
//               icon: Icons.school_rounded,
//               title: 'Student Management',
//               subtitle: 'Manage student information',
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => const StudentListScreen(),
//                   ),
//                 );
//               },
//             ),
//             const SizedBox(height: 10),

//             // Navigate to the team's existing Departments page.
//             _ModuleCard(
//               icon: Icons.apartment_rounded,
//               title: 'Department Management',
//               subtitle: 'Manage departments',
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => const DepartmentListScreen(),
//                   ),
//                 );
//               },
//             ),
//             const SizedBox(height: 10),

//             // Navigate to the team's existing Profile page.
//             _ModuleCard(
//               icon: Icons.person_rounded,
//               title: 'Profile',
//               subtitle: 'Manage user profile',
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => const ProfileScreen(),
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _SectionHeading extends StatelessWidget {
//   final String title;

//   const _SectionHeading({required this.title});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Container(
//           width: 4,
//           height: 24,
//           decoration: BoxDecoration(
//             color: DashboardScreen._primaryBlue,
//             borderRadius: BorderRadius.circular(8),
//           ),
//         ),
//         const SizedBox(width: 10),
//         Text(
//           title,
//           style: const TextStyle(
//             color: DashboardScreen._darkNavy,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ],
//     );
//   }
// }

// /// Keeps the existing module-card appearance and hover effect.
// /// The only added behavior is opening the corresponding existing page.
// class _ModuleCard extends StatefulWidget {
//   final IconData icon;
//   final String title;
//   final String subtitle;
//   final VoidCallback onTap;

//   const _ModuleCard({
//     required this.icon,
//     required this.title,
//     required this.subtitle,
//     required this.onTap,
//   });

//   @override
//   State<_ModuleCard> createState() => _ModuleCardState();
// }

// class _ModuleCardState extends State<_ModuleCard> {
//   bool _isHovered = false;

//   @override
//   Widget build(BuildContext context) {
//     return MouseRegion(
//       cursor: SystemMouseCursors.click,
//       onEnter: (_) => setState(() => _isHovered = true),
//       onExit: (_) => setState(() => _isHovered = false),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           borderRadius: BorderRadius.circular(16),
//           onTap: widget.onTap,
//           child: AnimatedContainer(
//             duration: const Duration(milliseconds: 180),
//             curve: Curves.easeOut,
//             padding: const EdgeInsets.symmetric(
//               horizontal: 16,
//               vertical: 15,
//             ),
//             decoration: BoxDecoration(
//               color: _isHovered ? const Color(0xFFF2F7FF) : Colors.white,
//               borderRadius: BorderRadius.circular(16),
//               border: Border.all(
//                 color: _isHovered
//                     ? const Color(0xFFB9D6FF)
//                     : const Color(0xFFE8EEF7),
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: _isHovered
//                       ? const Color(0x1A1769D2)
//                       : const Color(0x080F172A),
//                   blurRadius: _isHovered ? 12 : 7,
//                   offset: const Offset(0, 3),
//                 ),
//               ],
//             ),
//             child: Row(
//               children: [
//                 Container(
//                   width: 44,
//                   height: 44,
//                   decoration: BoxDecoration(
//                     color: DashboardScreen._lightBlue,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Icon(
//                     widget.icon,
//                     color: DashboardScreen._primaryBlue,
//                     size: 25,
//                   ),
//                 ),
//                 const SizedBox(width: 14),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         widget.title,
//                         style: const TextStyle(
//                           color: DashboardScreen._darkNavy,
//                           fontSize: 15,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       const SizedBox(height: 3),
//                       Text(
//                         widget.subtitle,
//                         style: TextStyle(
//                           color: Colors.blueGrey.shade500,
//                           fontSize: 12,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Icon(
//                   Icons.chevron_right_rounded,
//                   color: _isHovered
//                       ? DashboardScreen._primaryBlue
//                       : Colors.blueGrey.shade300,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// /// Overview cards display summary information and are not clickable.
// class _OverviewCard extends StatelessWidget {
//   final String count;
//   final String label;
//   final IconData icon;

//   const _OverviewCard({
//     required this.count,
//     required this.label,
//     required this.icon,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: const Color(0xFFDCEAFF)),
//         boxShadow: const [
//           BoxShadow(
//             color: Color(0x0A1769D2),
//             blurRadius: 10,
//             offset: Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Container(
//             width: 48,
//             height: 48,
//             decoration: const BoxDecoration(
//               color: DashboardScreen._lightBlue,
//               shape: BoxShape.circle,
//             ),
//             child: Icon(
//               icon,
//               color: DashboardScreen._primaryBlue,
//               size: 25,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Text(
//             count,
//             style: const TextStyle(
//               color: DashboardScreen._darkNavy,
//               fontSize: 25,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           Text(
//             label,
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               color: Colors.blueGrey.shade600,
//               fontSize: 12,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../data/services/department_service.dart';
import '../../../data/services/student_service.dart';
import '../../departments/screens/department_list_screen.dart';
import '../../shared/widgets/screen_header.dart';
import '../../students/screens/student_form_screen.dart';
import '../../students/screens/student_list_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  void _open(BuildContext context, Widget screen) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => screen));

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppColors.background,
        body: AnimatedBuilder(
          animation: StudentService.instance,
          builder: (context, _) {
            final students = StudentService.instance.students;
            final departments = DepartmentService.instance.departments;
            final female = students.where((s) => s.gender == 'Female').length;
            final male = students.length - female;
            final recent = students.reversed.take(3).toList();

            return ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                // Dark top area: header + hero
                Container(
                  padding: EdgeInsets.fromLTRB(20, MediaQuery.paddingOf(context).top + 14, 20, 24),
                  decoration: BoxDecoration(
                    gradient: headerGradient,
                    borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
                  ),
                  child: Column(
                    children: [
                      _header(context),
                      const SizedBox(height: 22),
                      _hero(context, students.length, departments.length),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sectionTitle('Quick Access'),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _quick(Icons.person_add_alt_1_rounded, 'Add student', () => _open(context, const StudentFormScreen())),
                          const SizedBox(width: 12),
                          _quick(Icons.school_rounded, 'Students', () => _open(context, const StudentListScreen())),
                          const SizedBox(width: 12),
                          _quick(Icons.apartment_rounded, 'Departments', () => _open(context, const DepartmentListScreen())),
                        ],
                      ),
                      const SizedBox(height: 24),
                      _card(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Student Overview', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                            const SizedBox(height: 4),
                            const Text('Gender distribution', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                            const SizedBox(height: 18),
                            _thickBar('Male', male, students.length, AppColors.primary),
                            const SizedBox(height: 16),
                            _thickBar('Female', female, students.length, const Color(0xFFD6336C)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(child: _sectionTitle('By Department')),
                          _seeAll(() => _open(context, const DepartmentListScreen())),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _card(
                        child: Column(
                          children: [
                            for (var i = 0; i < departments.length; i++)
                              _thinBar(
                                departments[i].name,
                                students.where((s) => s.departmentId == departments[i].id).length,
                                students.length,
                                isLast: i == departments.length - 1,
                              ),
                          ],
                        ),
                      ),
                      if (recent.isNotEmpty) ...[
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(child: _sectionTitle('Recently Added')),
                            _seeAll(() => _open(context, const StudentListScreen())),
                          ],
                        ),
                        const SizedBox(height: 12),
                        for (final s in recent)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _recentTile(context, _initials(s.fullName), s.fullName, s.studentCode),
                          ),
                      ],
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      );

  // ---------- Header ----------

  Widget _header(BuildContext context) => Row(
        children: [
          Container(
            padding: const EdgeInsets.all(2.5),
            decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
            child: const CircleAvatar(
              radius: 23,
              backgroundColor: AppColors.lightBlue,
              child: Text('AU', style: TextStyle(color: AppColors.primaryDark, fontWeight: FontWeight.w800, fontSize: 15)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Hello, Admin', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white)),
                const SizedBox(height: 2),
                Text('$_greeting · Administrator', style: TextStyle(fontSize: 12.5, color: Colors.white.withValues(alpha: 0.7))),
              ],
            ),
          ),
          _roundButton(Icons.search_rounded, () => _open(context, const StudentListScreen())),
          const SizedBox(width: 10),
          _roundButton(Icons.notifications_none_rounded, () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('No new notifications.')),
            );
          }),
        ],
      );

  Widget _roundButton(IconData icon, VoidCallback onTap) => Material(
        color: Colors.white.withValues(alpha: 0.14),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(width: 44, height: 44, child: Icon(icon, size: 22, color: Colors.white)),
        ),
      );

  // ---------- Hero ----------

  Widget _hero(BuildContext context, int students, int departments) => Container(
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: Colors.white.withValues(alpha: 0.10),
          border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -18,
              bottom: -14,
              child: Icon(Icons.school_rounded, size: 120, color: Colors.white.withValues(alpha: 0.10)),
            ),
            Positioned(
              right: 22,
              top: 18,
              child: Icon(Icons.auto_stories_rounded, size: 40, color: Colors.white.withValues(alpha: 0.35)),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Welcome back', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: -0.3, color: Colors.white)),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: 210,
                    child: Text(
                      '$students ${students == 1 ? 'student' : 'students'} across $departments departments are registered.',
                      style: TextStyle(fontSize: 13, height: 1.4, color: Colors.white.withValues(alpha: 0.75)),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppColors.primaryDark,
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                          shape: const StadiumBorder(),
                        ),
                        onPressed: () => _open(context, const StudentFormScreen()),
                        icon: const Icon(Icons.add_rounded, size: 18),
                        label: const Text('Add student', style: TextStyle(fontWeight: FontWeight.w700)),
                      ),
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: BorderSide(color: Colors.white.withValues(alpha: 0.5)),
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                          shape: const StadiumBorder(),
                        ),
                        onPressed: () => _open(context, const StudentListScreen()),
                        child: const Text('View students', style: TextStyle(fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  // ---------- Building blocks ----------

  Widget _sectionTitle(String text) => Text(
        text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
      );

  Widget _seeAll(VoidCallback onTap) => GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: const Padding(
          padding: EdgeInsets.symmetric(vertical: 4),
          child: Text('See all', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 13.5)),
        ),
      );

  Widget _card({required Widget child}) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 16, offset: const Offset(0, 6)),
          ],
        ),
        child: child,
      );

  Widget _quick(IconData icon, String label, VoidCallback onTap) => Expanded(
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(18),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(14)),
                    child: Icon(icon, size: 24, color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

  Widget _thickBar(String label, int count, int total, Color color) {
    final factor = total == 0 ? 0.0 : (count / total).clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600))),
            Text('$count / $total', style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700)),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Stack(
            children: [
              Container(height: 40, color: color.withValues(alpha: 0.12)),
              FractionallySizedBox(
                widthFactor: factor,
                child: Container(height: 40, color: color),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _thinBar(String name, int count, int total, {bool isLast = false}) => Padding(
        padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: Text(name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600))),
                Text('$count', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: total == 0 ? 0 : count / total,
                minHeight: 9,
                color: AppColors.primaryDark,
                backgroundColor: AppColors.lightBlue,
              ),
            ),
          ],
        ),
      );

  Widget _recentTile(BuildContext context, String initials, String name, String code) => Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: () => _open(context, const StudentListScreen()),
          borderRadius: BorderRadius.circular(18),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.primary,
                  child: Text(initials, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text(code, style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
              ],
            ),
          ),
        ),
      );
}