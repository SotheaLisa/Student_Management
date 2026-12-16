import 'package:flutter/material.dart';

class StudentAvatar extends StatelessWidget {
  const StudentAvatar({super.key, required this.name, this.imageUrl, this.radius = 24});

  final String name;
  final String? imageUrl;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final initials = name.trim().split(RegExp(r'\s+')).where((part) => part.isNotEmpty).take(2).map((part) => part[0].toUpperCase()).join();
    return CircleAvatar(
      radius: radius,
      backgroundImage: imageUrl == null || imageUrl!.isEmpty ? null : NetworkImage(imageUrl!),
      child: imageUrl == null || imageUrl!.isEmpty ? Text(initials.isEmpty ? '?' : initials) : null,
    );
  }
}
