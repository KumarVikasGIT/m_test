import 'package:m_test/generated/json/base/json_convert_content.dart';
import 'package:m_test/network/model/response/auth_response_entity.dart';

AuthResponseEntity $AuthResponseEntityFromJson(Map<String, dynamic> json) {
  final AuthResponseEntity authResponseEntity = AuthResponseEntity();
  final String? accessToken = jsonConvert.convert<String>(json['accessToken']);
  if (accessToken != null) {
    authResponseEntity.accessToken = accessToken;
  }
  final String? refreshToken = jsonConvert.convert<String>(
      json['refreshToken']);
  if (refreshToken != null) {
    authResponseEntity.refreshToken = refreshToken;
  }
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    authResponseEntity.id = id;
  }
  final String? username = jsonConvert.convert<String>(json['username']);
  if (username != null) {
    authResponseEntity.username = username;
  }
  final String? email = jsonConvert.convert<String>(json['email']);
  if (email != null) {
    authResponseEntity.email = email;
  }
  final String? firstName = jsonConvert.convert<String>(json['firstName']);
  if (firstName != null) {
    authResponseEntity.firstName = firstName;
  }
  final String? lastName = jsonConvert.convert<String>(json['lastName']);
  if (lastName != null) {
    authResponseEntity.lastName = lastName;
  }
  final String? gender = jsonConvert.convert<String>(json['gender']);
  if (gender != null) {
    authResponseEntity.gender = gender;
  }
  final String? image = jsonConvert.convert<String>(json['image']);
  if (image != null) {
    authResponseEntity.image = image;
  }
  return authResponseEntity;
}

Map<String, dynamic> $AuthResponseEntityToJson(AuthResponseEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['accessToken'] = entity.accessToken;
  data['refreshToken'] = entity.refreshToken;
  data['id'] = entity.id;
  data['username'] = entity.username;
  data['email'] = entity.email;
  data['firstName'] = entity.firstName;
  data['lastName'] = entity.lastName;
  data['gender'] = entity.gender;
  data['image'] = entity.image;
  return data;
}

extension AuthResponseEntityExtension on AuthResponseEntity {
  AuthResponseEntity copyWith({
    String? accessToken,
    String? refreshToken,
    int? id,
    String? username,
    String? email,
    String? firstName,
    String? lastName,
    String? gender,
    String? image,
  }) {
    return AuthResponseEntity()
      ..accessToken = accessToken ?? this.accessToken
      ..refreshToken = refreshToken ?? this.refreshToken
      ..id = id ?? this.id
      ..username = username ?? this.username
      ..email = email ?? this.email
      ..firstName = firstName ?? this.firstName
      ..lastName = lastName ?? this.lastName
      ..gender = gender ?? this.gender
      ..image = image ?? this.image;
  }
}