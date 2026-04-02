import 'package:equatable/equatable.dart';
import 'package:m_test/network/model/response/auth_response_entity.dart';

// ═══════════════════════════════════════════════════════════════
// AuthStatus
// ═══════════════════════════════════════════════════════════════

enum AuthStatus {
  loading,         // app start — SharedPrefs check ho raha hai
  unauthenticated, // koi session nahi — LoginScreen
  freshUser,       // abhi register kiya — OnboardingScreen
  authenticated,   // valid session — HomeScreen
  submitting,      // login/register API call in-flight
  failure,         // login/register fail hua
  guest,         // login/register fail hua
}

// ═══════════════════════════════════════════════════════════════
// AuthState
// ═══════════════════════════════════════════════════════════════

class AuthState extends Equatable {
  const AuthState({
    this.status = AuthStatus.loading,
    this.user,
    this.error,
  });

  final AuthStatus status;
  final AuthResponseEntity? user;
  final String? error;  // auto-clears jab status failure se bahar nikle

  // ─── Named constructors ────────────────────────────────────
  const AuthState.loading()
      : status = AuthStatus.loading,
        user = null,
        error = null;

  const AuthState.unauthenticated()
      : status = AuthStatus.unauthenticated,
        user = null,
        error = null;

  const AuthState.authenticated(AuthResponseEntity u)
      : status = AuthStatus.authenticated,
        user = u,
        error = null;

  const AuthState.freshUser(AuthResponseEntity u)
      : status = AuthStatus.freshUser,
        user = u,
        error = null;

  const AuthState.submitting()
      : status = AuthStatus.submitting,
        user = null,
        error = null;

  const AuthState.guest()
      : status = AuthStatus.guest,
        user = null,
        error = null;

  const AuthState.failure(String message)
      : status = AuthStatus.failure,
        user = null,
        error = message;

  // ─── copyWith — error auto-clears when status leaves failure
  AuthState copyWith({
    AuthStatus? status,
    AuthResponseEntity? user,
    String? error,
  }) {
    final newStatus = status ?? this.status;
    return AuthState(
      status: newStatus,
      user: user ?? this.user,
      // error sirf failure status mein rehta hai
      error: newStatus == AuthStatus.failure ? (error ?? this.error) : null,
    );
  }

  // ─── Convenience getters ───────────────────────────────────
  bool get isLoading       => status == AuthStatus.loading;
  bool get isAuthenticated => status == AuthStatus.authenticated;
  bool get isUnauthenticated => status == AuthStatus.unauthenticated;
  bool get isSubmitting    => status == AuthStatus.submitting;
  bool get isFreshUser     => status == AuthStatus.freshUser;
  bool get isFailure       => status == AuthStatus.failure;
  bool get isGuest         => status == AuthStatus.guest;


  @override
  List<Object?> get props => [status, user, error];
}