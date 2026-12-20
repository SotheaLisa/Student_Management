// import 'package:flutter/material.dart';
// import '../../shared/widgets/custom_text_field.dart';
// import '../../shared/widgets/main_app_bar.dart';
// import '../../shared/widgets/primary_button.dart';

// class StudentFormScreen extends StatefulWidget {
//   const StudentFormScreen({super.key});

//   @override
//   State<StudentFormScreen> createState() => _StudentFormScreenState();
// }

// class _StudentFormScreenState extends State<StudentFormScreen> {
//   final _formKey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) => Scaffold(
//         appBar: const MainAppBar(title: 'Add student'),
//         body: Form(
//           key: _formKey,
//           child: ListView(padding: const EdgeInsets.all(16), children: [
//             CustomTextField(label: 'Full name', prefixIcon: Icons.person_outline, validator: _required),
//             const SizedBox(height: 12),
//             CustomTextField(label: 'Student ID', prefixIcon: Icons.badge_outlined, validator: _required),
//             const SizedBox(height: 12),
//             CustomTextField(label: 'Email', prefixIcon: Icons.email_outlined, keyboardType: TextInputType.emailAddress),
//             const SizedBox(height: 12),
//             CustomTextField(label: 'Department', prefixIcon: Icons.apartment_outlined),
//             const SizedBox(height: 24),
//             PrimaryButton(label: 'Save student', onPressed: () {
//               if (_formKey.currentState!.validate()) Navigator.of(context).pop();
//             }),
//           ]),
//         ),
//       );

//   String? _required(String? value) => value == null || value.trim().isEmpty ? 'This field is required' : null;
// }


import 'package:flutter/material.dart';

import '../../../data/models/student.dart';
import '../../../data/services/department_service.dart';
import '../../../data/services/student_service.dart';
import '../../../utils/date_helper.dart';
import '../../../utils/validators.dart';
import '../../shared/widgets/primary_button.dart';
import '../../shared/widgets/screen_header.dart';
import '../../../data/api_client.dart';
class StudentFormScreen extends StatefulWidget {
  const StudentFormScreen({super.key, this.student});

  final Student? student;

  @override
  State<StudentFormScreen> createState() =>
      _StudentFormScreenState();
}

class _StudentFormScreenState extends State<StudentFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _name = TextEditingController();
  final _code = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _dob = TextEditingController();

  String? _gender;
  int? _departmentId;
  DateTime? _dateOfBirth;

  bool get _isEditing => widget.student != null;

  static const Color _primary = Color(0xFF1765CC);
  static const Color _textDark = Color(0xFF202B40);
  static const Color _textMuted = Color(0xFF778294);
  static const Color _border = Color(0xFFE4EAF2);
  static const Color _fieldBg = Color(0xFFF7F9FC);

  @override
  void initState() {
    super.initState();

    final student = widget.student;
    if (student == null) return;

    _name.text = student.fullName;
    _code.text = student.studentCode;
    _email.text = student.email;
    _phone.text = student.phone;
    _gender = student.gender;
    _departmentId = student.departmentId;
    _dateOfBirth = student.dateOfBirth;
    _dob.text = DateHelper.formatDate(student.dateOfBirth);
  }

  @override
  void dispose() {
    _name.dispose();
    _code.dispose();
    _email.dispose();
    _phone.dispose();
    _dob.dispose();
    super.dispose();
  }

  bool _sameDate(DateTime? a, DateTime? b) {
    if (a == null || b == null) return a == b;

    return a.year == b.year &&
        a.month == b.month &&
        a.day == b.day;
  }

  // Check whether the user has changed any information.
  bool get _hasUnsavedChanges {
    final original = widget.student;

    if (original == null) {
      return _name.text.isNotEmpty ||
          _code.text.isNotEmpty ||
          _email.text.isNotEmpty ||
          _phone.text.isNotEmpty ||
          _dob.text.isNotEmpty ||
          _gender != null ||
          _departmentId != null ||
          _dateOfBirth != null;
    }

    return _name.text != original.fullName ||
        _code.text != original.studentCode ||
        _email.text != original.email ||
        _phone.text != original.phone ||
        _gender != original.gender ||
        _departmentId != original.departmentId ||
        !_sameDate(_dateOfBirth, original.dateOfBirth);
  }

  // Cancel and confirm before discarding entered information.
  Future<void> _cancel() async {
    if (!_hasUnsavedChanges) {
      Navigator.of(context).pop();
      return;
    }

    final shouldDiscard = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        icon: const Icon(
          Icons.warning_amber_rounded,
          color: Color(0xFFE59A23),
          size: 36,
        ),
        title: const Text(
          'Discard changes?',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: _textDark,
          ),
        ),
        content: const Text(
          'Are you sure you want to leave? Your entered information will not be saved.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: _textMuted,
            height: 1.5,
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        actions: [
          OutlinedButton(
            onPressed: () =>
                Navigator.pop(dialogContext, false),
            style: OutlinedButton.styleFrom(
              foregroundColor: _textDark,
              side: const BorderSide(color: _border),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Keep Editing'),
          ),
          ElevatedButton(
            onPressed: () =>
                Navigator.pop(dialogContext, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFD94848),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Discard'),
          ),
        ],
      ),
    );

    if (shouldDiscard == true && mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dateOfBirth ?? DateTime(2005),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: _primary,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: _textDark,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked == null || !mounted) return;

    setState(() {
      _dateOfBirth = picked;
      _dob.text = DateHelper.formatDate(picked);
    });
  }

  String? _validateCode(String? value) {
    final error = Validators.studentCode(value);
    if (error != null) return error;

    final taken = StudentService.instance.studentCodeExists(
      value!.trim(),
      exceptId: widget.student?.id,
    );

    return taken ? 'This student ID is already used' : null;
  }

    Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final service = StudentService.instance;
    final code = _code.text.trim().toUpperCase();

    try {
      if (_isEditing) {
        await service.updateStudent(
          id: widget.student!.id,
          studentCode: code,
          fullName: _name.text,
          gender: _gender!,
          dateOfBirth: _dateOfBirth!,
          email: _email.text,
          phone: _phone.text,
          departmentId: _departmentId!,
        );
      } else {
        await service.addStudent(
          studentCode: code,
          fullName: _name.text,
          gender: _gender!,
          dateOfBirth: _dateOfBirth!,
          email: _email.text,
          phone: _phone.text,
          departmentId: _departmentId!,
        );
      }
    } on ApiException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
      return;
    }

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(_isEditing ? 'Student updated.' : 'Student added.')),
    );
    Navigator.of(context).pop(true);
  }

  InputDecoration _inputDecoration({
    required String label,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(
        icon,
        color: _textMuted,
        size: 20,
      ),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: _fieldBg,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 17,
      ),
      labelStyle: const TextStyle(
        color: _textMuted,
        fontSize: 14,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: _primary,
          width: 1.5,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Colors.redAccent,
          width: 1.5,
        ),
      ),
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType? keyboardType,
    TextCapitalization textCapitalization =
        TextCapitalization.none,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textCapitalization: textCapitalization,
      validator: validator,
      style: const TextStyle(
        color: _textDark,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      decoration: _inputDecoration(
        label: label,
        icon: icon,
      ),
    );
  }

  Widget _section({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: _textDark,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: _textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          ...children,
        ],
      ),
    );
  }

  Widget _fieldGap() => const SizedBox(height: 17);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      body: Column(
        children: [
          ScreenHeader(
            title: _isEditing ? 'Edit Student' : 'New Student',
            subtitle: _isEditing
                ? 'Update student information'
                : 'Add a new student to your records',
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                20,
                22,
                20,
                24,
              ),
              keyboardDismissBehavior:
                  ScrollViewKeyboardDismissBehavior.onDrag,
              child: Form(
                key: _formKey,
                autovalidateMode:
                    AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _section(
                      title: 'Personal Information',
                      subtitle: 'Basic student details',
                      icon: Icons.person_outline_rounded,
                      iconColor: _primary,
                      children: [
                        _textField(
                          controller: _name,
                          label: 'Full name',
                          icon: Icons.person_outline_rounded,
                          validator: Validators.fullName,
                          textCapitalization:
                              TextCapitalization.words,
                        ),
                        _fieldGap(),
                        _textField(
                          controller: _code,
                          label: 'Student ID',
                          icon: Icons.badge_outlined,
                          validator: _validateCode,
                          textCapitalization:
                              TextCapitalization.characters,
                        ),
                        _fieldGap(),
                        DropdownButtonFormField<String>(
                          initialValue: _gender,
                          isExpanded: true,
                          decoration: _inputDecoration(
                            label: 'Gender',
                            icon: Icons.wc_outlined,
                          ),
                          style: const TextStyle(
                            color: _textDark,
                            fontSize: 14,
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'Male',
                              child: Text('Male'),
                            ),
                            DropdownMenuItem(
                              value: 'Female',
                              child: Text('Female'),
                            ),
                          ],
                          onChanged: (value) {
                            _gender = value;
                          },
                          validator: (value) =>
                              value == null
                                  ? 'Select a gender'
                                  : null,
                        ),
                        _fieldGap(),
                        TextFormField(
                          controller: _dob,
                          readOnly: true,
                          onTap: _pickDate,
                          style: const TextStyle(
                            color: _textDark,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          decoration: _inputDecoration(
                            label: 'Date of birth',
                            icon: Icons.calendar_month_outlined,
                            suffixIcon: const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: _textMuted,
                            ),
                          ),
                          validator: (value) =>
                              Validators.required(
                            value,
                            'Date of birth',
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    _section(
                      title: 'Contact Information',
                      subtitle: 'Student contact details',
                      icon: Icons.contact_mail_outlined,
                      iconColor: const Color(0xFF13877B),
                      children: [
                        _textField(
                          controller: _email,
                          label: 'Email address',
                          icon: Icons.email_outlined,
                          keyboardType:
                              TextInputType.emailAddress,
                          validator: Validators.email,
                        ),
                        _fieldGap(),
                        _textField(
                          controller: _phone,
                          label: 'Phone number',
                          icon: Icons.phone_outlined,
                          keyboardType: TextInputType.phone,
                          validator: Validators.phone,
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    _section(
                      title: 'Academic Information',
                      subtitle: 'Student department assignment',
                      icon: Icons.school_outlined,
                      iconColor: const Color(0xFF743DD1),
                      children: [
                        DropdownButtonFormField<int>(
                          initialValue: _departmentId,
                          isExpanded: true,
                          decoration: _inputDecoration(
                            label: 'Department',
                            icon: Icons.apartment_outlined,
                          ),
                          style: const TextStyle(
                            color: _textDark,
                            fontSize: 14,
                          ),
                          items: [
                            for (final department
                                in DepartmentService
                                    .instance.departments)
                              DropdownMenuItem(
                                value: department.id,
                                child: Text(
                                  department.name,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                          onChanged: (value) {
                            _departmentId = value;
                          },
                          validator: (value) =>
                              value == null
                                  ? 'Select a department'
                                  : null,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bottom actions: Cancel and Save.
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
              20,
              14,
              20,
              14 + MediaQuery.paddingOf(context).bottom,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(
                  color: _border.withValues(alpha: 0.9),
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.025),
                  blurRadius: 12,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: OutlinedButton(
                    onPressed: _cancel,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 52),
                      foregroundColor: _textDark,
                      side: const BorderSide(
                        color: _border,
                        width: 1.2,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  flex: 2,
                  child: PrimaryButton(
                    label: _isEditing
                        ? 'Save Changes'
                        : 'Add Student',
                    onPressed: _save,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
