import 'dart:io';

void main() {
  print("What is your name?");
  String? name = stdin.readLineSync(); // Stores user input
  print("Hello, $name!");
}
