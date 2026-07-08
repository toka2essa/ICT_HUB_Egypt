void main() {
  int age = 22;
  double salary = 5000.50;
  bool isStudent = true;
  String name = "Ahmed";

  List<String> cities = ["Cairo", "Alexandria", "Giza"];
  cities.add("Luxor");
  cities.remove("Giza");

  Map<String, dynamic> student = {
    "name": name,
    "age": age,
    "city": "Cairo",
  };

  var country = "Egypt";
  dynamic value = 100;
  value = "Flutter";

  final currentYear = DateTime.now().year;
  const pi = 3.14159;

  print("Name: $name");
  print("Age: $age");
  print("Salary: $salary");
  print("Student: $isStudent");
  print("Cities: $cities");
  print("Student Map: $student");
  print("Country: $country");
  print("Value: $value");
  print("Current Year: $currentYear");
  print("Pi: $pi");
}