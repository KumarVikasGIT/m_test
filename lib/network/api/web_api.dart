import 'package:dio/dio.dart';
import 'package:m_test/network/model/response/user_response_list_entity.dart';
import 'package:retrofit/retrofit.dart';

import '../model/response/auth_response_entity.dart';

part 'web_api.g.dart';

@RestApi(baseUrl: "https://dummyjson.com")
abstract class WebApi {
  factory WebApi(Dio dio, {String? adminBaseUrl}) {
    return _WebApi(dio, baseUrl: adminBaseUrl);
  }

  @POST("/auth/login")
  Future<AuthResponseEntity> userLogin(
    @Field("username") String username,
    @Field("password") String password,
    @Field("expireInMins") String expireTime,
  );

  @POST("/auth/refresh")
  Future<AuthResponseEntity> userRefresh(@Field("refreshToken") String rToken);

  @GET("/users")
  Future<UserResponseListEntity> getUserList(
    @Header("Authorization") String token, {
    @Query("limit") int? limit,
    @Query("skip") int? skip,
  });

  @GET("/users/{id}")
  Future<UserResponseListUsers> getUserById(
    @Header("Authorization") String token,
    @Path("id") String id,
  );

  @PUT("/users/{id}")
  Future<UserResponseListUsers> putUserById(
    @Header("Authorization") String token,
    @Path("id") String id,
    @Field("firstName") String firstName,
    @Field("lastName") String lastName,
  );
}
