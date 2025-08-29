class UserReport {
  final String id;
  final List<String> emergencyTypes;
  final bool isAnonymous;
  final String status;
  final DateTime sentAt;

  UserReport({
    required this.id,
    required this.emergencyTypes,
    required this.isAnonymous,
    required this.status,
    required this.sentAt,
  });

  factory UserReport.fromJson(Map<String, dynamic> json) {
    return UserReport(
      id: json['id'],
      emergencyTypes: List<String>.from(json['emergency_type']),
      isAnonymous: json['is_anonymous'],
      status: json['status'],
      sentAt: DateTime.parse(json['sent_at']),
    );
  }
}
