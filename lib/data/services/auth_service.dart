import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../Features/auth/models/token_model.dart';
import '../../Features/auth/models/user_model.dart';


class AuthService {
  static final _storage = FlutterSecureStorage();

  static const _userKey = 'current_user';
  static const _accessTokenKey = 'access_token';
  static const _refreshTokenKey = 'refresh_token';

  // Save user data (as JSON string)
  static Future<void> saveUserData(UserModel user) async {
    final userJson = jsonEncode(user.toJson());  // <-- encode properly
    await _storage.write(key: _userKey, value: userJson);
  }

  // Get user data
  static Future<UserModel?> getUser() async {
    final userStr = await _storage.read(key: _userKey);
    if (userStr == null) return null;

    try {
      final Map<String, dynamic> userMap = jsonDecode(userStr);  // <-- decode properly
      return UserModel.fromJson(userMap);
    } catch (e) {
      print('Error decoding user JSON: $e');
      return null;
    }
  }

  // Save token data
  static Future<void> saveTokenData(Token token) async {
    await _storage.write(key: _accessTokenKey, value: token.accessToken);
    await _storage.write(key: _refreshTokenKey, value: token.refreshToken);
  }

  // Get access token
  static Future<String?> getAccessToken() async {
    return await _storage.read(key: _accessTokenKey);
  }

  // Get refresh token
  static Future<String?> getRefreshToken() async {
    return await _storage.read(key: _refreshTokenKey);
  }

  // Clear all data
  static Future<void> clearAllData() async {
    await _storage.delete(key: _userKey);
    await _storage.delete(key: _accessTokenKey);
    await _storage.delete(key: _refreshTokenKey);
  }
}
