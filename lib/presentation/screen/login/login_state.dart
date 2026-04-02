import 'package:equatable/equatable.dart';

// ═══════════════════════════════════════════════════════════════
// LoginState
// ═══════════════════════════════════════════════════════════════

enum LoginStatus { initial, submitting, success, failure }

class LoginState extends Equatable {
  const LoginState({
    this.status = LoginStatus.initial,
    this.error,
  });

  final LoginStatus status;
  final String? error;

  bool get isInitial    => status == LoginStatus.initial;
  bool get isSubmitting => status == LoginStatus.submitting;
  bool get isSuccess    => status == LoginStatus.success;
  bool get isFailure    => status == LoginStatus.failure;

  LoginState copyWith({
    LoginStatus? status,
    String? error,
  }) {
    final newStatus = status ?? this.status;
    return LoginState(
      status: newStatus,
      // error sirf failure pe rehta hai
      error: newStatus == LoginStatus.failure ? (error ?? this.error) : null,
    );
  }

  @override
  List<Object?> get props => [status, error];
}