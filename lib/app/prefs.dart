import 'package:shared_preferences/shared_preferences.dart';

// ═══════════════════════════════════════════════════════════════
// P3Prefs — Single source of truth for all local storage
//
// Two layers:
//   SharedPreferences  → non-sensitive data (JWT, settings, flags)
//   FlutterSecureStorage → sensitive crypto data (LDK, wrappedLDK, userSalt)
//
// Usage:
//   await P3Prefs.init();          // call once in main.dart
//   P3Prefs.i.authToken            // read
//   await P3Prefs.i.setAuthToken() // write
//   await P3Prefs.i.clearAuth()    // logout
// ═══════════════════════════════════════════════════════════════

class P3Prefs {
  P3Prefs._();
  static final P3Prefs i = P3Prefs._();

  late SharedPreferences _prefs;

  static Future<void> init() async {
    i._prefs = await SharedPreferences.getInstance();
  }

  static const _k = _PrefKeys();

  // JWT access token
  String? get authToken => _prefs.getString(_k.authToken);
  Future<void> setAuthToken(String token) =>
      _prefs.setString(_k.authToken, token);

  // Token expiry — epoch milliseconds
  int? get tokenExpiry => _prefs.getInt(_k.tokenExpiry);
  Future<void> setTokenExpiry(int expiry) =>
      _prefs.setInt(_k.tokenExpiry, expiry);

  // Refresh token
  String? get refreshToken => _prefs.getString(_k.refreshToken);
  Future<void> setRefreshToken(String token) =>
      _prefs.setString(_k.refreshToken, token);

  // User json
  String? get userJson => _prefs.getString(_k.userJson);
  Future<void> setUserJson(String token) =>
      _prefs.setString(_k.userJson, token);

  // Token validity check
  bool get isTokenValid {
    final token = authToken;
    final expiry = tokenExpiry;
    if (token == null || expiry == null) return false;
    // 60s buffer — refresh before it actually expires
    return DateTime.now().millisecondsSinceEpoch < (expiry - 60000);
  }

  // Full wipe — account delete ya debug reset ke liye
  Future<void> clearAll() async {
    await _prefs.clear();
  }
}

// ═══════════════════════════════════════════════════════════════
// Private keys — raw strings sirf yahan hain
// ═══════════════════════════════════════════════════════════════
class _PrefKeys {
  const _PrefKeys();

  // Auth — SharedPreferences
  final String authToken     = 'auth_token';
  final String tokenExpiry   = 'auth_token_expiry';
  final String refreshToken  = 'auth_refresh_token';

  final String userJson  = 'user_json';


}