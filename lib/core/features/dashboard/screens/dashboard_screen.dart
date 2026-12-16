import 'package:flutter/material.dart';

import '../widgets/dashboard_header.dart';
import '../../students/screens/student_list_screen.dart';
import '../../departments/screens/department_list_screen.dart';
import '../../profile/screens/profile_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const Color _primaryBlue = Color(0xFF1769D2);
  static const Color _lightBlue = Color(0xFFEAF3FF);
  static const Color _darkNavy = Color(0xFF14213D);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Management'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: _primaryBlue,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const DashboardHeader(),
            const SizedBox(height: 24),
            const _SectionHeading(title: 'Overview'),
            const SizedBox(height: 14),
            const Row(
              children: [
                Expanded(
                  child: _OverviewCard(
                    count: '120',
                    label: 'Students',
                    icon: Icons.groups_rounded,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _OverviewCard(
                    count: '4',
                    label: 'Departments',
                    icon: Icons.account_balance_rounded,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 26),
            const _SectionHeading(title: 'System Modules'),
            const SizedBox(height: 14),

            // Navigate to the team's existing Students page.
            _ModuleCard(
              icon: Icons.school_rounded,
              title: 'Student Management',
              subtitle: 'Manage student information',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const StudentListScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 10),

            // Navigate to the team's existing Departments page.
            _ModuleCard(
              icon: Icons.apartment_rounded,
              title: 'Department Management',
              subtitle: 'Manage departments',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const DepartmentListScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 10),

            // Navigate to the team's existing Profile page.
            _ModuleCard(
              icon: Icons.person_rounded,
              title: 'Profile',
              subtitle: 'Manage user profile',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProfileScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final String title;

  const _SectionHeading({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 24,
          decoration: BoxDecoration(
            color: DashboardScreen._primaryBlue,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            color: DashboardScreen._darkNavy,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

/// Keeps the existing module-card appearance and hover effect.
/// The only added behavior is opening the corresponding existing page.
class _ModuleCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ModuleCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  State<_ModuleCard> createState() => _ModuleCardState();
}

class _ModuleCardState extends State<_ModuleCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 15,
            ),
            decoration: BoxDecoration(
              color: _isHovered ? const Color(0xFFF2F7FF) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _isHovered
                    ? const Color(0xFFB9D6FF)
                    : const Color(0xFFE8EEF7),
              ),
              boxShadow: [
                BoxShadow(
                  color: _isHovered
                      ? const Color(0x1A1769D2)
                      : const Color(0x080F172A),
                  blurRadius: _isHovered ? 12 : 7,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: DashboardScreen._lightBlue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    widget.icon,
                    color: DashboardScreen._primaryBlue,
                    size: 25,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                          color: DashboardScreen._darkNavy,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        widget.subtitle,
                        style: TextStyle(
                          color: Colors.blueGrey.shade500,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: _isHovered
                      ? DashboardScreen._primaryBlue
                      : Colors.blueGrey.shade300,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Overview cards display summary information and are not clickable.
class _OverviewCard extends StatelessWidget {
  final String count;
  final String label;
  final IconData icon;

  const _OverviewCard({
    required this.count,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFDCEAFF)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A1769D2),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: DashboardScreen._lightBlue,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: DashboardScreen._primaryBlue,
              size: 25,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            count,
            style: const TextStyle(
              color: DashboardScreen._darkNavy,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.blueGrey.shade600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
