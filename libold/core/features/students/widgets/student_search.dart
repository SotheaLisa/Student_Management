import 'package:flutter/material.dart';

class StudentSearch extends StatelessWidget {
  const StudentSearch({super.key, required this.onChanged, this.controller});

  final ValueChanged<String> onChanged;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) => TextField(
        controller: controller,
        onChanged: onChanged,
        decoration: const InputDecoration(
          hintText: 'Search students',
          prefixIcon: Icon(Icons.search),
          border: OutlineInputBorder(),
        ),
      );
}
