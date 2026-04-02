import 'package:equatable/equatable.dart';
import 'package:m_test/network/model/response/user_response_list_entity.dart';

enum ProfileStatus { initial, loading, success, updateSuccess, failure }


class ProfileState extends Equatable {
  final UserResponseListUsers? userData;
  final ProfileStatus? userListStatus;
  final String? error;

  const ProfileState({
    this.userData,
    this.userListStatus,
    this.error,
  });

  static const _keep = Object();

  ProfileState copyWith({
    UserResponseListUsers? userData,
    ProfileStatus? userListStatus,
    Object? error = _keep,
  }) {
    return ProfileState(
      userData: userData ?? this.userData,
      userListStatus: userListStatus ?? this.userListStatus,
      error: identical(error, _keep) ? this.error : error as String?,
    );
  }

  @override
  List<Object?> get props => [
    userData,
    userListStatus,
    error,
  ];
}