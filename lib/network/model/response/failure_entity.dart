import 'package:m_test/generated/json/base/json_field.dart';
import 'package:m_test/generated/json/failure_entity.g.dart';
import 'dart:convert';
export 'package:m_test/generated/json/failure_entity.g.dart';

@JsonSerializable()
class FailureEntity {
	String? message = '';

	FailureEntity();

	factory FailureEntity.fromJson(Map<String, dynamic> json) => $FailureEntityFromJson(json);

	Map<String, dynamic> toJson() => $FailureEntityToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}