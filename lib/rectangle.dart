import 'geometric_object.dart';

class Rectangle extends GeometricObject {
  double height;
  double width;

  Rectangle({
    this.height = 1.0,
    this.width = 1.0,
    super.color,
    super.filled,
  });

  double getArea() {
    return width * height;
  }

  double getPerimeter() {
    return 2 * (width + height);
  }

  @override
  String toString() {
    return 'Rectangle: height = $height, width = $width';
  }
}