class Student {
  String name;
  List<double> grades;

  Student(this.name, [List<double>? initialGrades])
    : grades = initialGrades ?? [];

  void addGrade(double grade) {
    grades.add(grade);
  }

  double calculateAverage() {
    if (grades.isEmpty) return 0.0;
    double sum = grades.reduce((value, element) => value + element);
    return sum / grades.length;
  }

  @override
  String toString() {
    return 'Nombre: $name, Notas: $grades, Promedio: ${calculateAverage().toStringAsFixed(2)}';
  }
}

class StudentModel {
  List<Student> _students = [];

  List<Student> get students => List.from(_students);

  void addStudent(Student student) {
    _students.add(student);
  }

  void addStudentWithName(String name) {
    _students.add(Student(name));
  }

  List<Student> searchStudentsByName(String name) {
    return _students
        .where(
          (student) => student.name.toLowerCase().contains(name.toLowerCase()),
        )
        .toList();
  }

  Student? getStudentByName(String name) {
    try {
      return _students.firstWhere(
        (student) => student.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }

  void addGradeToStudent(String studentName, double grade) {
    Student? student = getStudentByName(studentName);
    student?.addGrade(grade);
  }

  double getClassAverage() {
    if (_students.isEmpty) return 0.0;
    double totalSum = _students.fold(
      0.0,
      (sum, student) => sum + student.calculateAverage(),
    );
    return totalSum / _students.length;
  }

  int get studentCount => _students.length;
}
