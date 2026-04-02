import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_test/app/prefs.dart';
import 'package:m_test/network/repository/user_repository.dart';

import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, DiscoverState> {
  final int _limit = 10;
  int _skip = 0;

  bool _hasReachedMax = false;
  bool _isFetching = false;

  HomeBloc() : super(const DiscoverState()) {
    on<UserListRequested>(_onFeedRequested);
    on<UserListRefreshRequested>(_onRefresh);
  }

  /// 🔄 Refresh
  Future<void> _onRefresh(
      UserListRefreshRequested event,
      Emitter<DiscoverState> emit,
      ) async {
    _skip = 0;
    _hasReachedMax = false;

    emit(state.copyWith(
      userList: [],
      userListStatus: DiscoverStatus.loading,
      error: null,
    ));

    add(UserListRequested());
  }

  Future<void> _onFeedRequested(
      UserListRequested event,
      Emitter<DiscoverState> emit,
      ) async {
    if (_hasReachedMax || _isFetching) return;

    _isFetching = true;

    /// Show loader only for first page
    if (_skip == 0) {
      emit(state.copyWith(
        userListStatus: DiscoverStatus.loading,
        error: null,
      ));
    }

    try {
      final result = await UserRepository().getUsers(
        token: P3Prefs.i.authToken!,
        limit: _limit,
        skip: _skip,
      );

      final users = result.users ?? [];

      /// Check end of list
      if (users.isEmpty) {
        _hasReachedMax = true;
      } else {
        _skip += _limit;
      }

      emit(
        state.copyWith(
          userListStatus: DiscoverStatus.success,
          userList: _skip == _limit
              ? users
              : [...state.userList, ...users],
        ),
      );
    } catch (e) {
      print(e.toString());
      emit(state.copyWith(
        userListStatus: DiscoverStatus.failure,
        error: e.toString(),
      ));
    }

    _isFetching = false;
  }
}