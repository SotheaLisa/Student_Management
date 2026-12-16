import 'package:flutter/material.dart';

class DepartmentCard extends StatelessWidget {
  const DepartmentCard({super.key, required this.name, this.studentCount = 0, this.onTap});

  final String name;
  final int studentCount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          onTap: onTap,
          leading: const CircleAvatar(child: Icon(Icons.apartment_outlined)),
          title: Text(name),
          subtitle: Text('$studentCount students'),
          trailing: const Icon(Icons.chevron_right),
        ),
      );
}
