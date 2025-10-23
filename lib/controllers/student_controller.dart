import 'dart:io';
import '../models/student_model.dart';
import '../views/student_view.dart';

class StudentController {
  late StudentModel model;
  late StudentView view;

  StudentController() {
    model = StudentModel();
    view = StudentView();

    // Agregar algunos estudiantes de ejemplo
    _initializeSampleData();
  }

  void _initializeSampleData() {
    model.addStudentWithName('Ana García');
    model.addStudentWithName('Carlos López');
    model.addStudentWithName('María Rodríguez');

    // Agregar algunas notas de ejemplo
    model.addGradeToStudent('Ana García', 8.5);
    model.addGradeToStudent('Ana García', 9.0);
    model.addGradeToStudent('Carlos López', 7.0);
    model.addGradeToStudent('Carlos López', 8.0);
    model.addGradeToStudent('María Rodríguez', 9.5);
    model.addGradeToStudent('María Rodríguez', 8.8);
  }

  void run() {
    bool exit = false;

    view.showMessage('=== SISTEMA DE GESTIÓN DE ESTUDIANTES ===');
    view.showMessage('Estudiantes de ejemplo cargados: ${model.studentCount}');

    while (!exit) {
      view.showMenu();
      String? input = stdin.readLineSync()?.trim();

      switch (input) {
        case '1':
          _addStudent();
          break;

        case '2':
          _searchStudent();
          break;

        case '3':
          _addGradeToStudent();
          break;

        case '4':
          _showAllStudents();
          break;

        case '5':
          _showClassAverage();
          break;

        case '6':
          view.showSuccess('¡Hasta luego!');
          exit = true;
          break;

        default:
          view.showError('Opción no válida. Por favor seleccione 1-6');
      }
    }
  }

  void _addStudent() {
    String name = view.getInput('Ingrese el nombre del estudiante: ');

    if (name.isEmpty) {
      view.showError('El nombre no puede estar vacío');
      return;
    }

    if (model.getStudentByName(name) != null) {
      view.showError('Ya existe un estudiante con ese nombre');
      return;
    }

    model.addStudentWithName(name);
    view.showSuccess('Estudiante "$name" agregado correctamente');
  }

  void _searchStudent() {
    String name = view.getInput('Ingrese el nombre a buscar: ');

    if (name.isEmpty) {
      view.showError('El nombre no puede estar vacío');
      return;
    }

    List<Student> foundStudents = model.searchStudentsByName(name);

    if (foundStudents.isEmpty) {
      view.showMessage('No se encontraron estudiantes con el nombre "$name"');
    } else {
      view.showMessage('Estudiantes encontrados:');
      view.displayStudents(foundStudents);
    }
  }

  void _addGradeToStudent() {
    String name = view.getInput('Ingrese el nombre del estudiante: ');

    if (name.isEmpty) {
      view.showError('El nombre no puede estar vacío');
      return;
    }

    Student? student = model.getStudentByName(name);

    if (student == null) {
      view.showError('No se encontró al estudiante "$name"');
      return;
    }

    double grade = view.getNumber('Ingrese la nota para ${student.name}: ');

    if (grade < 0 || grade > 10) {
      view.showError('La nota debe estar entre 0 y 10');
      return;
    }

    model.addGradeToStudent(name, grade);
    view.showSuccess('Nota $grade agregada a ${student.name}');
    view.displayStudentDetails(student);
  }

  void _showAllStudents() {
    if (model.students.isEmpty) {
      view.showMessage('No hay estudiantes registrados');
      return;
    }

    view.displayStudents(model.students);
    view.showMessage('Total de estudiantes: ${model.studentCount}');
  }

  void _showClassAverage() {
    if (model.students.isEmpty) {
      view.showMessage('No hay estudiantes registrados');
      return;
    }

    double classAverage = model.getClassAverage();
    view.displayClassAverage(classAverage);
  }
}
