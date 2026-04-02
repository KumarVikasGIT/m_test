import 'package:m_test/generated/json/base/json_field.dart';
import 'package:m_test/generated/json/refresh_user_entity.g.dart';
import 'dart:convert';
export 'package:m_test/generated/json/refresh_user_entity.g.dart';

@JsonSerializable()
class RefreshUserEntity {
	String? accessToken = '';
	String? refreshToken = '';

	RefreshUserEntity();

	factory RefreshUserEntity.fromJson(Map<String, dynamic> json) => $RefreshUserEntityFromJson(json);

	Map<String, dynamic> toJson() => $RefreshUserEntityToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}