import 'geometric_object.dart';
import 'person.dart';
import 'rectangle.dart';
import 'shape.dart';
import 'student.dart';
import 'teacher.dart';
import 'triangle.dart';

void main() {
  GeometricObject geo = GeometricObject(color: 'green', filled: true);
  print(geo);

  Triangle tri = Triangle(side1: 3, side2: 4, side3: 5, color: 'blue', filled: true);
  print(tri);
  print('Area: ${tri.getArea()}, Perimeter: ${tri.getPerimeter()}');

  Rectangle rect = Rectangle(height: 4, width: 6, color: 'red', filled: true);
  print(rect);
  print('Area: ${rect.getArea()}, Perimeter: ${rect.getPerimeter()}');

  Person person = Person('Mona', 'Cairo');
  print(person);

  Student student = Student('Ali', 'Zagazig');
  student.addCourseGrade('Dart', 95);
  student.addCourseGrade('OOP', 90);
  student.printGrades();
  print('Average: ${student.getAverageGrades()}');

  Teacher teacher = Teacher('Dr. Sara', 'Cairo');
  print(teacher.addCourse('Math')); // true
  print(teacher.addCourse('Math')); // false
  print(teacher.removeCourse('Physics')); // false
  print(teacher.removeCourse('Math')); // true

  List<Shape> shapes = [
    ShapeRectangle(5, 3, 'green'),
    ShapeTriangle(6, 4, 'yellow'),
  ];
  for (Shape shape in shapes) {
    print('$shape -> Area: ${shape.getArea()}');
  }
}