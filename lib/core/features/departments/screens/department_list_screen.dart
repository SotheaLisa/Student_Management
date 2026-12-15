import 'package:flutter/material.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/main_app_bar.dart';

class DepartmentListScreen extends StatelessWidget {
  const DepartmentListScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: const MainAppBar(title: 'Departments'),
        body: const EmptyState(
          title: 'No departments yet',
          message: 'Departments will appear here when they are added.',
          icon: Icons.apartment_outlined,
        ),
      );
}
