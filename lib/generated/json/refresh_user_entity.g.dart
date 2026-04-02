import 'package:m_test/generated/json/base/json_convert_content.dart';
import 'package:m_test/network/model/response/refresh_user_entity.dart';

RefreshUserEntity $RefreshUserEntityFromJson(Map<String, dynamic> json) {
  final RefreshUserEntity refreshUserEntity = RefreshUserEntity();
  final String? accessToken = jsonConvert.convert<String>(json['accessToken']);
  if (accessToken != null) {
    refreshUserEntity.accessToken = accessToken;
  }
  final String? refreshToken = jsonConvert.convert<String>(
      json['refreshToken']);
  if (refreshToken != null) {
    refreshUserEntity.refreshToken = refreshToken;
  }
  return refreshUserEntity;
}

Map<String, dynamic> $RefreshUserEntityToJson(RefreshUserEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['accessToken'] = entity.accessToken;
  data['refreshToken'] = entity.refreshToken;
  return data;
}

extension RefreshUserEntityExtension on RefreshUserEntity {
  RefreshUserEntity copyWith({
    String? accessToken,
    String? refreshToken,
  }) {
    return RefreshUserEntity()
      ..accessToken = accessToken ?? this.accessToken
      ..refreshToken = refreshToken ?? this.refreshToken;
  }
}