import 'package:flutter/material.dart';

import '../../../data/services/department_service.dart';
import '../../../utils/validators.dart';
import '../../shared/widgets/custom_text_field.dart';
import '../../shared/widgets/main_app_bar.dart';
import '../../shared/widgets/primary_button.dart';
import '../../../data/api_client.dart';
class DepartmentFormScreen extends StatefulWidget {
  const DepartmentFormScreen({super.key});

  @override
  State<DepartmentFormScreen> createState() => _DepartmentFormScreenState();
}

class _DepartmentFormScreenState extends State<DepartmentFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _code = TextEditingController();
  final _description = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _code.dispose();
    _description.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    final error = Validators.required(value, 'Department name');
    if (error != null) return error;
    return DepartmentService.instance.nameExists(value!) ? 'This department already exists' : null;
  }

  String? _validateCode(String? value) {
    final error = Validators.required(value, 'Code');
    if (error != null) return error;
    if (!RegExp(r'^[A-Za-z]{2,5}$').hasMatch(value!.trim())) return 'Use 2 to 5 letters, like CS';
    return DepartmentService.instance.codeExists(value) ? 'This code is already used' : null;
  }

    Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    try {
      await DepartmentService.instance.addDepartment(
        code: _code.text,
        name: _name.text,
        description: _description.text,
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
      return;
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Department created.')));
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(title: 'Create department'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              CustomTextField(
                controller: _name,
                label: 'Department name',
                prefixIcon: Icons.apartment_outlined,
                validator: _validateName,
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _code,
                label: 'Code (example: CS)',
                prefixIcon: Icons.tag,
                validator: _validateCode,
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _description,
                label: 'Description (optional)',
                prefixIcon: Icons.notes_outlined,
              ),
              const SizedBox(height: 24),
              PrimaryButton(label: 'Create department', onPressed: _save),
            ],
          ),
        ),
      ),
    );
  }
}