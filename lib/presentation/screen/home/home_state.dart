import 'package:equatable/equatable.dart';
import 'package:m_test/network/model/response/user_response_list_entity.dart';

enum DiscoverStatus { initial, loading, success, failure }


class DiscoverState extends Equatable {
  final List<UserResponseListUsers> userList;
  final DiscoverStatus? userListStatus;
  final String? error;

  const DiscoverState({
    this.userList = const [],
    this.userListStatus,
    this.error,
  });

  static const _keep = Object();

  DiscoverState copyWith({
    List<UserResponseListUsers>? userList,
    DiscoverStatus? userListStatus,
    Object? error = _keep,
  }) {
    return DiscoverState(
      userList: userList ?? this.userList,
      userListStatus: userListStatus ?? this.userListStatus,
      error: identical(error, _keep) ? this.error : error as String?,
    );
  }

  @override
  List<Object?> get props => [
    userList,
    userListStatus,
    error,
  ];
}