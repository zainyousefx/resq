class EmergencyType {
  final String emergencyType;
  final String description;

  EmergencyType({required this.emergencyType, required this.description});

  factory EmergencyType.fromJson(Map<String, dynamic> json) {
    return EmergencyType(
      emergencyType: json['emergency_type'],
      description: json['description'],
    );
  }
}
