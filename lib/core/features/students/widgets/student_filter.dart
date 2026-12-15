import 'package:flutter/material.dart';

class StudentFilter extends StatelessWidget {
  const StudentFilter({super.key, required this.departments, required this.value, required this.onChanged});

  final List<String> departments;
  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) => DropdownButtonFormField<String?>(
        value: value,
        decoration: const InputDecoration(labelText: 'Department', border: OutlineInputBorder()),
        items: [
          const DropdownMenuItem<String?>(value: null, child: Text('All departments')),
          ...departments.map((department) => DropdownMenuItem<String?>(value: department, child: Text(department))),
        ],
        onChanged: onChanged,
      );
}
