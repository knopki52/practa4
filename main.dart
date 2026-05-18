import 'dart:math';

// 1
class Cup {
  String drink;

  Cup(this.drink);
}

class Human {
  void drinkFrom(Cup cup) {}
}

// 2
class Wardrobe {
  List<String> items = [];

  void put(String item) {
    items.add(item);
  }

  void take(String item) {
    items.remove(item);
  }
}

// 3
class Plate {
  double weight;

  Plate(this.weight);
}

class Bar {
  double maxWeight;
  List<Plate> left = [];
  List<Plate> right = [];

  Bar(this.maxWeight);

  double get currentWeight {
    double sum = 0;
    for (var p in left) {
      sum += p.weight;
    }
    for (var p in right) {
      sum += p.weight;
    }
    return sum;
  }

  void addLeft(Plate plate) {
    if (currentWeight + plate.weight <= maxWeight) {
      left.add(plate);
    }
  }

  void addRight(Plate plate) {
    if (currentWeight + plate.weight <= maxWeight) {
      right.add(plate);
    }
  }
}

// 4
class MoneyConverter {
  double usdToRub(double usd) {
    return usd * 90;
  }

  double rubToUsd(double rub) {
    return rub / 90;
  }
}

// 5
class Garage<T> {
  List<T> items = [];

  void add(T item) {
    items.add(item);
  }

  void remove(T item) {
    items.remove(item);
  }
}

// 6
class MyNumber {
  int value;

  MyNumber(this.value);

  MyNumber operator +(MyNumber other) => MyNumber(value + other.value);
  MyNumber operator -(MyNumber other) => MyNumber(value - other.value);
  MyNumber operator *(MyNumber other) => MyNumber(value * other.value);
  MyNumber operator /(MyNumber other) => MyNumber(value ~/ other.value);
}

// 7
enum CarState { stop, drive, turn }

class Car {
  CarState state = CarState.stop;

  void drive() {
    state = CarState.drive;
  }

  void stop() {
    state = CarState.stop;
  }

  void turn() {
    state = CarState.turn;
  }
}

// 8
abstract class Figure {
  double area();
}

class Rectangle extends Figure {
  double a;
  double b;

  Rectangle(this.a, this.b);

  @override
  double area() => a * b;
}

class Triangle extends Figure {
  double a;
  double h;

  Triangle(this.a, this.h);

  @override
  double area() => a * h / 2;
}

class Circle extends Figure {
  double r;

  Circle(this.r);

  @override
  double area() => pi * r * r;
}

// 9
class NumeralConverter {
  String convert(String number, int from, int to) {
    int decimal = int.parse(number, radix: from);
    return decimal.toRadixString(to);
  }
}

// 10
class FigureList {
  List<Figure> figures = [];

  void add(Figure f) {
    figures.add(f);
  }

  Figure maxAreaFigure() {
    Figure max = figures[0];

    for (var f in figures) {
      if (f.area() > max.area()) {
        max = f;
      }
    }

    return max;
  }
}

// 11
abstract class Tableware {}

class Spoon extends Tableware {}

class Fork extends Tableware {}

class Knife extends Tableware {}

class DinnerTable {
  List<Tableware> items = [];

  void put(Tableware item) {
    items.add(item);
  }

  void take(Tableware item) {
    items.remove(item);
  }
}
