import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../global/auth/auth_bloc.dart';
import '../../../../global/auth/auth_event.dart';
import 'login_event.dart';
import 'login_state.dart';

// ═══════════════════════════════════════════════════════════════
// LoginBloc
//
// LoginBloc sirf screen ke liye hai — submitting state manage karta hai
// Actual login logic AuthBloc mein hai
// Login success hone pe AuthBloc navigate kar deta hai
// ═══════════════════════════════════════════════════════════════

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc({required AuthBloc authBloc})
      : _authBloc = authBloc,
        super(const LoginState()) {
    on<LoginSubmitted>(_onSubmitted,);
  }

  final AuthBloc _authBloc;

  Future<void> _onSubmitted(
      LoginSubmitted event,
      Emitter<LoginState> emit,
      ) async {
    emit(state.copyWith(status: LoginStatus.submitting));

    // AuthBloc ko fire karo — woh actual API call karta hai
    _authBloc.add(AuthLoginRequested(
      email: event.email,
      password: event.password,
    ));

    // AuthBloc ka result wait karo
    final authState = await _authBloc.stream.firstWhere(
          (s) => s.isAuthenticated || s.isFailure,
    );

    if (authState.isFailure) {
      emit(state.copyWith(
        status: LoginStatus.failure,
        error: authState.error ?? 'Login failed. Try again.',
      ));
    } else {
      emit(state.copyWith(status: LoginStatus.success));
      // Navigation AuthBloc ke NavController se ho jaati hai
    }
  }
}