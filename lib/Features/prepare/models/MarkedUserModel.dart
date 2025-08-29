import 'package:resqtraining/Features/prepare/models/user_search_model.dart';

class MarkedUserModel {
  final UserSearchModel user;
  final String photoUrl;
  final String status;
  final String location;

  MarkedUserModel( {
    required this.user,
    required this.photoUrl,
    required this.status,
    required this.location
  });

  factory MarkedUserModel.fromJson(Map<String, dynamic> json) {
    return MarkedUserModel(
      user: UserSearchModel.fromJson(json),
      photoUrl: json['photo_url'] ?? '',
      status: json['status']?.toString() ?? 'UnSafe',
      location:json ['last_location'] != null
          ? json['last_location']['address']?.toString() ?? 'Unknown'
          : 'Unknown',
    );
  }
}
