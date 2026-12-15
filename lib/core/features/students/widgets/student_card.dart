import 'package:flutter/material.dart';
import 'student_avatar.dart';

class StudentCard extends StatelessWidget {
  const StudentCard({super.key, required this.name, required this.studentId, this.department, this.email, this.onTap});

  final String name;
  final String studentId;
  final String? department;
  final String? email;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          onTap: onTap,
          leading: StudentAvatar(name: name),
          title: Text(name),
          subtitle: Text([studentId, if (department != null) department!, if (email != null) email!].join(' • ')),
          trailing: const Icon(Icons.chevron_right),
        ),
      );
}
