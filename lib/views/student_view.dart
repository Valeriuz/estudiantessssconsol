import 'dart:io';
import '../models/student_model.dart';

class StudentView {
  void showMenu() {
    print('\n=== GESTIÓN DE ESTUDIANTES ===');
    print('1. Agregar estudiante');
    print('2. Buscar estudiante por nombre');
    print('3. Agregar nota a estudiante');
    print('4. Mostrar todos los estudiantes');
    print('5. Mostrar promedio de la clase');
    print('6. Salir');
    print('==============================');
    print('Seleccione una opción (1-6): ');
  }

  void showMessage(String message) {
    print(message);
  }

  void showError(String message) {
    print('\n❌ Error: $message');
  }

  void showSuccess(String message) {
    print('\n✅ $message');
  }

  String getInput(String prompt) {
    stdout.write(prompt);
    return stdin.readLineSync()?.trim() ?? '';
  }

  double getNumber(String prompt) {
    while (true) {
      stdout.write(prompt);
      String input = stdin.readLineSync()?.trim() ?? '';
      try {
        return double.parse(input);
      } catch (e) {
        showError('Por favor ingrese un número válido');
      }
    }
  }

  void displayStudents(List<Student> students) {
    if (students.isEmpty) {
      showMessage('No se encontraron estudiantes');
      return;
    }

    print('\n--- LISTA DE ESTUDIANTES ---');
    for (int i = 0; i < students.length; i++) {
      print('${i + 1}. ${students[i]}');
    }
    print('----------------------------');
  }

  void displayStudentDetails(Student student) {
    print('\n--- DETALLES DEL ESTUDIANTE ---');
    print('Nombre: ${student.name}');
    print('Notas: ${student.grades}');
    print('Promedio: ${student.calculateAverage().toStringAsFixed(2)}');
    print('--------------------------------');
  }

  void displayClassAverage(double average) {
    print('\n--- PROMEDIO DE LA CLASE ---');
    print('Promedio general: ${average.toStringAsFixed(2)}');
    print('----------------------------');
  }
}
