class SparkSpot {
  final String id;
  final String city;
  final String name;
  final double lat;
  final double lng;
  final String category;

  SparkSpot({
    required this.id,
    required this.city,
    required this.name,
    required this.lat,
    required this.lng,
    required this.category,
  });

  factory SparkSpot.fromJson(Map<String, dynamic> json) {
    return SparkSpot(
      id: json['id'],
      city: json['city'],
      name: json['name'],
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      category: json['category'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'city': city,
      'name': name,
      'lat': lat,
      'lng': lng,
      'category': category,
    };
  }
}
