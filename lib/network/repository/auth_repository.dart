import 'package:dio/dio.dart';
import 'package:m_test/network/api/web_api.dart';
import 'package:m_test/network/model/response/auth_response_entity.dart';

class AuthRepository {
  final WebApi api;

  AuthRepository(Dio dio) : api = WebApi(dio);

  Future<AuthResponseEntity> authUser({
    required String email,
    required String password,
  }) {
    return api.userLogin(email, password, "5");
  }

  Future<AuthResponseEntity> refreshUser({
    required String rToken,
  }) {
    return api.userRefresh(rToken);
  }
}