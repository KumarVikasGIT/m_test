import 'package:m_test/generated/json/base/json_convert_content.dart';
import 'package:m_test/network/model/response/failure_entity.dart';

FailureEntity $FailureEntityFromJson(Map<String, dynamic> json) {
  final FailureEntity failureEntity = FailureEntity();
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    failureEntity.message = message;
  }
  return failureEntity;
}

Map<String, dynamic> $FailureEntityToJson(FailureEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['message'] = entity.message;
  return data;
}

extension FailureEntityExtension on FailureEntity {
  FailureEntity copyWith({
    String? message,
  }) {
    return FailureEntity()
      ..message = message ?? this.message;
  }
}