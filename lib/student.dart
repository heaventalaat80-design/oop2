import 'person.dart';

class Student extends Person {
  int numCourses = 0;
  List<String> courses = [];
  List<int> grades = [];

  Student(super.name, super.address);

  void addCourseGrade(String course, int grade) {
    courses.add(course);
    grades.add(grade);
    numCourses++;
  }

  void printGrades() {
    List<String> formatted = [];
    for (int i = 0; i < numCourses; i++) {
      formatted.add('${courses[i]}:${grades[i]}');
    }
    print('${toString()} grades: ${formatted.join(', ')}');
  }

  double getAverageGrades() {
    if (grades.isEmpty) return 0.0;
    int sum = grades.reduce((a, b) => a + b);
    return sum / grades.length;
  }

  @override
  String toString() {
    return 'Student: ${super.toString()}';
  }
}