import 'package:flutter/material.dart';
import '../../shared/widgets/custom_text_field.dart';
import '../../shared/widgets/main_app_bar.dart';
import '../../shared/widgets/primary_button.dart';

class StudentFormScreen extends StatefulWidget {
  const StudentFormScreen({super.key});

  @override
  State<StudentFormScreen> createState() => _StudentFormScreenState();
}

class _StudentFormScreenState extends State<StudentFormScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: const MainAppBar(title: 'Add student'),
        body: Form(
          key: _formKey,
          child: ListView(padding: const EdgeInsets.all(16), children: [
            CustomTextField(label: 'Full name', prefixIcon: Icons.person_outline, validator: _required),
            const SizedBox(height: 12),
            CustomTextField(label: 'Student ID', prefixIcon: Icons.badge_outlined, validator: _required),
            const SizedBox(height: 12),
            CustomTextField(label: 'Email', prefixIcon: Icons.email_outlined, keyboardType: TextInputType.emailAddress),
            const SizedBox(height: 12),
            CustomTextField(label: 'Department', prefixIcon: Icons.apartment_outlined),
            const SizedBox(height: 24),
            PrimaryButton(label: 'Save student', onPressed: () {
              if (_formKey.currentState!.validate()) Navigator.of(context).pop();
            }),
          ]),
        ),
      );

  String? _required(String? value) => value == null || value.trim().isEmpty ? 'This field is required' : null;
}
