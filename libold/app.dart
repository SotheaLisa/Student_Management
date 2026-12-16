import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/features/dashboard/screens/dashboard_screen.dart';
class StudentManagementApp extends StatelessWidget {
  const StudentManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Student Management",
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const DashboardScreen(),
    );
  }
}