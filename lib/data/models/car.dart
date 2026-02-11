class Car {
  final String model;
  final double distance;
  final String imagePath;
  final double fueCapacity;
  final double pricePerHour;

  Car({
    required this.model,
    required this.distance,
    required this.imagePath,
    required this.fueCapacity,
    required this.pricePerHour,
  });

  factory Car.fromMap(Map<String, dynamic> map) {
    return Car(
      model: map['model'],
      distance: (map['distance'] as num).toDouble(),
      imagePath: map['imagePath'],
      fueCapacity: (map['fueCapacity'] as num).toDouble(),
      pricePerHour: (map['pricePerHour'] as num).toDouble(),
    );
  }
}
