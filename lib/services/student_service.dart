import 'package:flutter/foundation.dart';
import '../models/student.dart';

class StudentService extends ChangeNotifier {
  static final StudentService _instance = StudentService._internal();

  factory StudentService() => _instance;

  StudentService._internal();

  final List<Student> _students = [];
  int _nextId = 1;

  List<Student> get students => List.unmodifiable(_students);

  void addStudent(String name, String email, String phone) {
    final student = Student(
      id: _nextId.toString(),
      name: name,
      email: email,
      phone: phone,
    );
    _students.add(student);
    _nextId++;
    notifyListeners();
  }

  void removeStudent(String id) {
    _students.removeWhere((s) => s.id == id);
    notifyListeners();
  }
}
