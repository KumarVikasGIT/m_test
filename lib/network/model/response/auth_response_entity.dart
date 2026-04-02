import 'package:m_test/generated/json/base/json_field.dart';
import 'package:m_test/generated/json/auth_response_entity.g.dart';
import 'dart:convert';
export 'package:m_test/generated/json/auth_response_entity.g.dart';

@JsonSerializable()
class AuthResponseEntity {
	String? accessToken = '';
	String? refreshToken = '';
	int? id = 0;
	String? username = '';
	String? email = '';
	String? firstName = '';
	String? lastName = '';
	String? gender = '';
	String? image = '';

	AuthResponseEntity();

	factory AuthResponseEntity.fromJson(Map<String, dynamic> json) => $AuthResponseEntityFromJson(json);

	Map<String, dynamic> toJson() => $AuthResponseEntityToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}