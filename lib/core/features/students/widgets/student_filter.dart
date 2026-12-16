import 'package:flutter/material.dart';
import '../../../constants/app_colors.dart';

class StudentFilter extends StatelessWidget {
  const StudentFilter({super.key, required this.departments, required this.value, required this.onChanged});

  final List<String> departments;
  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) => DropdownButtonFormField<String?>(
        value: value,
        decoration: InputDecoration(
          labelText: 'Department',
          filled: true,
          fillColor: const Color(0xFFFAFCFF),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.border),
          ),
        ),
        items: [
          const DropdownMenuItem<String?>(value: null, child: Text('All departments')),
          ...departments.map((department) => DropdownMenuItem<String?>(value: department, child: Text(department))),
        ],
        onChanged: onChanged,
      );
}
