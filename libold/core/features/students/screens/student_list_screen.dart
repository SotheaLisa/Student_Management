import 'package:flutter/material.dart';
import 'student_form_screen.dart';
import '../widgets/student_filter.dart';
import '../widgets/student_search.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/main_app_bar.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  String? _department;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: const MainAppBar(title: 'Students'),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            StudentSearch(onChanged: (_) {}),
            const SizedBox(height: 12),
            StudentFilter(departments: const [], value: _department, onChanged: (value) => setState(() => _department = value)),
            const Expanded(child: EmptyState(title: 'No students yet', message: 'Add students to see them listed here.', icon: Icons.school_outlined)),
          ]),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const StudentFormScreen()),
          ),
          icon: const Icon(Icons.add),
          label: const Text('Add student'),
        ),
      );
}
