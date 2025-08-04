import 'package:resqtraining/Features/prepare/models/user_search_model.dart';

class MarkedUserModel {
  final UserSearchModel user;
  final String photoUrl;
  final bool isMarkedSafe;

  MarkedUserModel({
    required this.user,
    required this.photoUrl,
    required this.isMarkedSafe,
  });

  factory MarkedUserModel.fromJson(Map<String, dynamic> json) {
    return MarkedUserModel(
      user: UserSearchModel.fromJson(json['user']),
      photoUrl: json['photo_url'] ?? '',
      isMarkedSafe: json['is_marked_safe'] ?? false,
    );
  }
}
