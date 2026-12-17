class Employee {
  final int id;
  final String name;
  final String department;
  final String code; // contoh: EMP-001

  const Employee({
    required this.id,
    required this.name,
    required this.department,
    required this.code,
  });

  factory Employee.fromMap(Map<String, Object?> m) => Employee(
        id: m['id'] as int,
        name: m['name'] as String,
        department: m['department'] as String,
        code: m['employee_code'] as String,
      );
}