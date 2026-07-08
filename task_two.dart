void main() {
  List<Map<String, dynamic>> students = [
    {"name": "Ahmed", "age": 20, "grade": "A"},
    {"name": "Ali", "age": 21, "grade": "B"},
    {"name": "Sara", "age": 19, "grade": "A"},
  ];

  students.forEach((student) {
    print(student["name"]);
  });

  students.add({
    "name": "Mona",
    "age": 22,
    "grade": "A+",
  });

  students.removeAt(1);

  print(students);
}