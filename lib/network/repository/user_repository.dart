import 'package:dio/dio.dart';
import 'package:m_test/network/api/web_api.dart';
import 'package:m_test/network/model/response/user_response_list_entity.dart';

class UserRepository {
  final WebApi api = WebApi(Dio());

  UserRepository();

  Future<UserResponseListEntity> getUsers({
    required String token,
    int? limit,
    int? skip,
  }) {
    return api.getUserList("Bearer $token", limit: limit ?? 10, skip: skip ?? 0);
  }

  Future<UserResponseListUsers> getUserById({
    required String token,
    required String userId,
  }) {
    return api.getUserById("Bearer $token", userId);
  }

  Future<UserResponseListUsers> putUserById({
    required String token,
    required String userId,
    required String firstName,
    required String lastName,
  }) {
    return api.putUserById("Bearer $token", userId, firstName, lastName);
  }
}
