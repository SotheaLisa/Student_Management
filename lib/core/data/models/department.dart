class Department {
  const Department({
    required this.id,
    required this.code,
    required this.name,
    required this.description,
  });

  factory Department.fromJson(Map<String, dynamic> json) => Department(
        id: json['id'] as int,
        code: json['code'] as String? ?? '',
        name: json['name'] as String? ?? '',
        description: json['description'] as String? ?? '',
      );

  final int id;
  final String code;
  final String name;
  final String description;
}