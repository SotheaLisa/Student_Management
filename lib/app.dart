// import 'package:flutter/material.dart';

// import 'core/features/dashboard/screens/dashboard_screen.dart';
// import 'core/features/departments/screens/department_list_screen.dart';
// import 'core/features/profile/screens/profile_screen.dart';
// import 'core/features/shared/widgets/bottom_nav_bar.dart';
// import 'core/features/students/screens/student_list_screen.dart';
// import 'core/theme/app_theme.dart';

// class StudentManagementApp extends StatelessWidget {
//   const StudentManagementApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Student Management',
//       debugShowCheckedModeBanner: false,
//       theme: AppTheme.lightTheme,
//       home: const MainNavigationShell(),
//     );
//   }
// }

// /// Main application shell for the four main sections.
// /// IndexedStack keeps each screen alive while switching tabs.
// class MainNavigationShell extends StatefulWidget {
//   const MainNavigationShell({super.key});

//   @override
//   State<MainNavigationShell> createState() => _MainNavigationShellState();
// }

// class _MainNavigationShellState extends State<MainNavigationShell> {
//   int _currentIndex = 0;

//   static const List<Widget> _screens = [
//     DashboardScreen(),
//     StudentListScreen(),
//     DepartmentListScreen(),
//     ProfileScreen(),
//   ];

//   void _onDestinationSelected(int index) {
//     if (index == _currentIndex) return;
//     setState(() => _currentIndex = index);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: IndexedStack(index: _currentIndex, children: _screens),
//       bottomNavigationBar: BottomNavBar(
//         currentIndex: _currentIndex,
//         onTap: _onDestinationSelected,
//       ),
//     );
//   }
// }
import 'core/data/services/department_service.dart';
import 'core/data/services/student_service.dart';
import 'package:flutter/material.dart';
import 'core/features/dashboard/screens/dashboard_screen.dart';
import 'core/features/departments/screens/department_list_screen.dart';
import 'core/features/profile/screens/profile_screen.dart';
import 'core/features/shared/widgets/bottom_nav_bar.dart';
import 'core/features/students/screens/student_list_screen.dart';
import 'core/theme/app_theme.dart';

class StudentManagementApp extends StatelessWidget {
  const StudentManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Management',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainNavigationShell(),
    );
  }
}
 

/// Main application shell for the four main sections (mobile only).
/// IndexedStack keeps each screen alive while switching tabs.
class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _currentIndex = 0;

  static const List<Widget> _screens = [
    DashboardScreen(),
    StudentListScreen(),
    DepartmentListScreen(),
    ProfileScreen(),
  ];
    @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await DepartmentService.instance.load();
    await StudentService.instance.load();
    final error = DepartmentService.instance.error ?? StudentService.instance.error;
    if (error != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
    }
  }
  void _onDestinationSelected(int index) {
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onDestinationSelected,
      ),
    );
  }
}
