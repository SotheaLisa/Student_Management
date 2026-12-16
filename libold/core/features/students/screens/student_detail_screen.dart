import 'package:flutter/material.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/main_app_bar.dart';

class StudentDetailScreen extends StatelessWidget {
  const StudentDetailScreen({super.key, this.studentId});

  final String? studentId;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: const MainAppBar(title: 'Student details'),
        body: EmptyState(
          title: 'Student details',
          message: studentId == null ? 'Select a student to view their profile.' : 'Student ID: $studentId',
          icon: Icons.person_outline,
        ),
      );
}
