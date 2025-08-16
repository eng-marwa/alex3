class Employee{
  final String name;
  final String position;
  final String department;
  String? email;
  String? phoneNumber;
  String? imageUrl;

  Employee({
    required this.name,
    required this.position,
    required this.department,
    this.email,
    this.phoneNumber,
    this.imageUrl,
  });
}