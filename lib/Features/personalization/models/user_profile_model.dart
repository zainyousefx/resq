class ChronicDisease {
  final String name;
  final String diagnosedYear;

  ChronicDisease({
    required this.name,
    required this.diagnosedYear,
  });

  factory ChronicDisease.fromJson(Map<String, dynamic> json) {
    return ChronicDisease(
      name: json['name'],
      diagnosedYear: json['diagnosed_year'],
    );
  }
}

class ChronicMedication {
  final String name;
  final String dosage;
  final String frequency;

  ChronicMedication({
    required this.name,
    required this.dosage,
    required this.frequency,
  });

  factory ChronicMedication.fromJson(Map<String, dynamic> json) {
    return ChronicMedication(
      name: json['name'],
      dosage: json['dosage'],
      frequency: json['frequency'],
    );
  }
}

class UserModelLite {
  final String firstName;
  final String lastName;
  final String username;
  final String email;
  final String phoneNumber;

  UserModelLite({
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.email,
    required this.phoneNumber,
  });

  factory UserModelLite.fromJson(Map<String, dynamic> json) {
    return UserModelLite(
      firstName: json['first_name'],
      lastName: json['last_name'],
      username: json['username'],
      email: json['email'],
      phoneNumber: json['phone_number'],
    );
  }
  UserModelLite copyWith({
    String? firstName,
    String? lastName,
    String? username,
    String? email,
    String? phoneNumber,
  }) {
    return UserModelLite(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      username: username ?? this.username,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
    );
  }

}

class UserProfile {
  final String id;
  final UserModelLite user;
  final List<String> profilePictures;
  final String bloodType;
  final List<ChronicDisease> chronicDiseases;
  final List<ChronicMedication> chronicMedications;

  UserProfile({
    required this.id,
    required this.user,
    required this.profilePictures,
    required this.bloodType,
    required this.chronicDiseases,
    required this.chronicMedications,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'],
      user: UserModelLite.fromJson(json['user']),
      profilePictures: List<String>.from(json['profile_pictures'] ?? []),
      bloodType: json['blood_type'] ?? 'Unknown',
      chronicDiseases: (json['chronic_diseases'] != null)
          ? (json['chronic_diseases'] as List)
          .map((e) => ChronicDisease.fromJson(e))
          .toList()
          : [],
      chronicMedications: (json['chronic_medications'] != null)
          ? (json['chronic_medications'] as List)
          .map((e) => ChronicMedication.fromJson(e))
          .toList()
          : [],
    );
  }
  UserProfile copyWith({UserModelLite? user}) {
    return UserProfile(
      id: id,
      user: user ?? this.user,
      profilePictures: profilePictures,
      bloodType: bloodType,
      chronicDiseases: chronicDiseases,
      chronicMedications: chronicMedications,
    );
  }


}
