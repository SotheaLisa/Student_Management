class Student {
  const Student({
    required this.id,
    required this.studentCode,
    required this.fullName,
    required this.gender,
    required this.dateOfBirth,
    required this.email,
    required this.phone,
    required this.departmentId,
    required this.createdAt,
  });

  factory Student.fromJson(Map<String, dynamic> json) => Student(
        id: json['id'] as int,
        studentCode: json['studentCode'] as String? ?? '',
        fullName: json['fullName'] as String? ?? '',
        gender: json['gender'] as String? ?? '',
        dateOfBirth: DateTime.parse(json['dateOfBirth'] as String),
        email: json['email'] as String? ?? '',
        phone: json['phone'] as String? ?? '',
        departmentId: json['departmentId'] as int,
        createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
      );

  final int id;
  final String studentCode;
  final String fullName;
  final String gender;
  final DateTime dateOfBirth;
  final String email;
  final String phone;
  final int departmentId;
  final DateTime createdAt;

  String get initials {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return '${parts.first.substring(0, 1)}${parts.last.substring(0, 1)}'.toUpperCase();
  }

  Student copyWith({
    int? id,
    String? studentCode,
    String? fullName,
    String? gender,
    DateTime? dateOfBirth,
    String? email,
    String? phone,
    int? departmentId,
    DateTime? createdAt,
  }) {
    return Student(
      id: id ?? this.id,
      studentCode: studentCode ?? this.studentCode,
      fullName: fullName ?? this.fullName,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      departmentId: departmentId ?? this.departmentId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
