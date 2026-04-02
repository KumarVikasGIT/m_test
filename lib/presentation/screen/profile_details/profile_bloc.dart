import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_test/app/prefs.dart';
import 'package:m_test/network/repository/user_repository.dart';
import 'package:m_test/presentation/screen/profile_details/profile_state.dart';

import 'profile_event.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(const ProfileState()) {
    on<UserDataRequested>(_onUserFetch);
    on<UserDataUpdateRequested>(_onUserUpdate);
  }

  /// 📥 GET USER
  Future<void> _onUserFetch(
      UserDataRequested event,
      Emitter<ProfileState> emit,
      ) async {
    emit(state.copyWith(
      userListStatus: ProfileStatus.loading,
      error: null,
    ));

    try {
      final result = await UserRepository().getUserById(
        token: P3Prefs.i.authToken!,
        userId: event.userId, // ✅ FIXED
      );

      emit(state.copyWith(
        userListStatus: ProfileStatus.success,
        userData: result,
      ));
    } catch (e) {
      emit(state.copyWith(
        userListStatus: ProfileStatus.failure,
        error: e.toString(),
      ));
    }
  }

  /// ✏️ UPDATE USER
  Future<void> _onUserUpdate(
      UserDataUpdateRequested event,
      Emitter<ProfileState> emit,
      ) async {
    emit(state.copyWith(
      userListStatus: ProfileStatus.loading,
    ));

    try {
      final result = await UserRepository().putUserById(
        token: P3Prefs.i.authToken!,
        userId: event.userId,
        firstName: event.firstName,
        lastName: event.lastName,
      );

      emit(state.copyWith(
        userListStatus: ProfileStatus.updateSuccess,
        userData: result,
      ));
    } catch (e) {
      emit(state.copyWith(
        userListStatus: ProfileStatus.failure,
        error: e.toString(),
      ));
    }
  }
}