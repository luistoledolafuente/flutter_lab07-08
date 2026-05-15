class Student {
  final String id;
  final String name;
  final String email;
  final String phone;

  Student({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
  });

  @override
  String toString() => 'Student(id: $id, name: $name)';
}
