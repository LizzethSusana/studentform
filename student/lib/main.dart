import 'package:flutter/material.dart';

import 'package:student/Student.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lista de Estudiantes',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const StudentPage(),
    );
  }
}

class StudentPage extends StatefulWidget {
  const StudentPage({super.key});

  @override
  State<StudentPage> createState() => _StudentPageState();
}

// Estado de la pantalla (porque los estudiantes van a cambiar dinámicamente)
class _StudentPageState extends State<StudentPage> {
  // Lista de estudiantes (al inicio vacía)
  final List<Student> students = [];

  // Controladores para leer lo que se escribe en los campos de texto
  final TextEditingController _txtName = TextEditingController();
  final TextEditingController _txtId = TextEditingController();

  // Método para agregar un nuevo estudiante
  void _addStudent() {
    // Obtenemos y limpiamos espacios en blanco
    final name = _txtName.text.trim();
    final id = _txtId.text.trim();

    // Validamos: que no estén vacíos
    if (name.isEmpty || id.isEmpty) {
      // Mostramos un mensaje si faltan datos
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Por favor ingresa nombre e ID")),
      );
      return;
    }

    // Si los datos son válidos, agregamos a la lista
    setState(() {
      students.add(Student(name, id));
    });

    // Limpiamos los campos de texto
    _txtName.clear();
    _txtId.clear();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestión de Estudiantes"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Campos de entrada
            TextField(
              controller: _txtName,
              decoration: const InputDecoration(
                labelText: "Nombre del estudiante",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _txtId,
              decoration: const InputDecoration(
                labelText: "ID del estudiante",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _addStudent,
              child: const Text("Agregar estudiante"),
            ),
            const SizedBox(height: 20),
            const Text(
              "Lista de estudiantes:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 10),
            // Lista con ListView
             // Lista dinámica de estudiantes
            Expanded(
              child: ListView.builder(
                itemCount: students.length,// cuántos estudiantes hay
                itemBuilder: (context, index) {
                  final student = students[index];// obtenemos cada estudiante
                     // Mostramos su nombre e ID
                  return ListTile(
                    leading: const Icon(Icons.person),
                    title: Text(student.name),
                    subtitle: Text("ID: ${student.studentId}"),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
