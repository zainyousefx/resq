class UserSearchModel {
  final int id;
  final String firstName;
  final String lastName;
  final String username;
  final String email;
  final String phoneNumber;
  final String role;

  UserSearchModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.email,
    required this.phoneNumber,
    required this.role,
  });

  factory UserSearchModel.fromJson(Map<String, dynamic> json) {
    final rawRole = (json['role'] != null && json['role'].isNotEmpty)
        ? json['role'][0]
        : '';

    final mappedRole = rawRole == 'emergency'
        ? 'Emergency'
        : rawRole == 'user'
        ? 'Regular'
        : '';

    return UserSearchModel(
      id: json['id'],
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      role: mappedRole,
    );
  }
}
