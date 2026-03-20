class Attendance {
  final String firstName;
  final String lastName;
  final double latitude;
  final double longitude;
  final DateTime timestamp;

  Attendance({required this.firstName, required this.lastName, required this.latitude, required this.longitude, required this.timestamp,});

  Map<String, dynamic> toJson() => {
    'firstName': firstName,
    'lastName': lastName,
    'latitude': latitude,
    'longitude': longitude,
    "timestamp": timestamp.toIso8601String(),
  };
}