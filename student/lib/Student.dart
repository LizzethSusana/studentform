import 'package:student/Person.dart';

// La clase Student hereda de Person
class Student extends Person {
  // Propiedad extra que solo los estudiantes tienen
  String studentId;

  // Constructor: recibe name e id, y pasa el name al constructor de Person
  Student(String name, this.studentId) : super(name);
}