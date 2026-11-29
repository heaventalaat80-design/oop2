abstract class Shape {
  String color;

  Shape(this.color);

  double getArea();

  @override
  String toString();
}

class ShapeRectangle extends Shape {
  int length;
  int width;

  ShapeRectangle(this.length, this.width, super.color);

  @override
  double getArea() {
    return (length * width).toDouble();
  }

  @override
  String toString() {
    return 'Rectangle(length: $length, width: $width, color: $color)';
  }
}

class ShapeTriangle extends Shape {
  int base;
  int height;

  ShapeTriangle(this.base, this.height, super.color);

  @override
  double getArea() {
    return 0.5 * base * height;
  }

  @override
  String toString() {
    return 'Triangle(base: $base, height: $height, color: $color)';
  }
}