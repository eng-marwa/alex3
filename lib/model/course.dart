class Course {
  final String name;
  final String description;
  final double price;
  final int duration; // in hours

  Course({
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
  });

  Course copyWith({
    String? name,
    String? description,
    double? price,
    int? duration,
  }) {
    return Course(
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      duration: duration ?? this.duration,
    );
  }
}
