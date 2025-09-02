class UserSearchModel {
  final int id; // This will be the user's ID (from "user" object)
  final String firstName;
  final String lastName;
  final String username;
  final String lastSeen;
  final String location;
  final bool online;

  final String role;
  final String photoUrl;

  UserSearchModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.lastSeen,
    required this.location,
    required this.online,

    required this.role,
    required this.photoUrl,
  });

  factory UserSearchModel.fromJson(Map<String, dynamic> json) {
    final user = json['user'] ?? {};

    final rawRole = (user['role'] != null && user['role'].isNotEmpty)
        ? user['role'][0]
        : '';

    final mappedRole = rawRole == 'emergency'
        ? 'Emergency'
        : rawRole == 'user'
        ? 'Regular'
        : '';

    return UserSearchModel(
      id: user['id'] ?? 0,
      firstName: user['first_name'] ?? '',
      lastName: user['last_name'] ?? '',
      username: user['username'] ?? '',
      lastSeen: user['last_seen'] ?? '',
      location:json ['last_location'] != null
          ? json['last_location']['address']?.toString() ?? 'Unknown'
          : 'Unknown',
      online: user['is_online'] ?? false,
      role: mappedRole,
      photoUrl: json['photo_url'] ?? '',
    );
  }
}
