// ═══════════════════════════════════════════════════════════════
// AuthEvent — user intents only, zero logic
// ═══════════════════════════════════════════════════════════════

abstract class AuthEvent {
  const AuthEvent();
}

// App start pe — SharedPrefs se session restore karo
class AuthSessionRestored extends AuthEvent {
  const AuthSessionRestored();
}

// Login button tap
class AuthLoginRequested extends AuthEvent {
  const AuthLoginRequested({
    required this.email,
    required this.password,
  });
  final String email;
  final String password;
}

// Register button tap
class AuthRegisterRequested extends AuthEvent {
  const AuthRegisterRequested({
    required this.username,
    required this.email,
    required this.password,
  });
  final String username;
  final String email;
  final String password;
}

// Logout button tap
class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

// Onboarding complete — freshUser → authenticated
class AuthOnboardingCompleted extends AuthEvent {
  const AuthOnboardingCompleted();
}

// Background token refresh
class AuthTokenRefreshNeeded extends AuthEvent {
  const AuthTokenRefreshNeeded();
}