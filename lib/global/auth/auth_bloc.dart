import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_test/network/model/response/auth_response_entity.dart';
import 'package:m_test/network/repository/auth_repository.dart';

import '../../app/prefs.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({AuthRepository? repo})
      : _repo = repo ?? AuthRepository(Dio()),
        super(const AuthState.loading()) {
    on<AuthSessionRestored>(_onSessionRestored);
    on<AuthLoginRequested>(_onLogin);
    on<AuthLogoutRequested>(_onLogout);
    on<AuthTokenRefreshNeeded>(_onRefresh);
  }

  final AuthRepository _repo;

  Timer? _refreshTimer;

  // ─────────────────────────────────────────────
  // SESSION RESTORE
  // ─────────────────────────────────────────────
  Future<void> _onSessionRestored(
      AuthSessionRestored event,
      Emitter<AuthState> emit,
      ) async {
    final prefs = P3Prefs.i;
    final token = prefs.authToken;

    if (token == null) {
      emit(const AuthState.unauthenticated());
      return;
    }

    /// Try refresh if expired
    if (!prefs.isTokenValid) {
      final refreshed = await _tryRefreshToken();
      if (!refreshed) {
        await _clearSession();
        emit(const AuthState.unauthenticated());
        return;
      }
    }

    try {
      final userJson = prefs.userJson;
      if (userJson == null) throw Exception();

      final user =
      AuthResponseEntity.fromJson(jsonDecode(userJson));

      emit(AuthState.authenticated(user));

      _startTokenPolling(); // ✅ START POLLING
    } catch (_) {
      await _clearSession();
      emit(const AuthState.unauthenticated());
    }
  }

  // ─────────────────────────────────────────────
  // LOGIN
  // ─────────────────────────────────────────────
  Future<void> _onLogin(
      AuthLoginRequested event,
      Emitter<AuthState> emit,
      ) async {
    emit(const AuthState.submitting());

    try {
      final result = await _withRetry(
            () => _repo.authUser(
          email: event.email,
          password: event.password,
        ),
      );

      await _saveSession(result);

      emit(AuthState.authenticated(result));
    } catch (e) {
      if (e is DioException) {
        emit(AuthState.failure(e.message ?? "Login failed"));
      } else {
        emit(AuthState.failure("Something went wrong"));
      }
    }
  }

  // ─────────────────────────────────────────────
  // LOGOUT
  // ─────────────────────────────────────────────
  Future<void> _onLogout(
      AuthLogoutRequested event,
      Emitter<AuthState> emit,
      ) async {
    _refreshTimer?.cancel();

    await _clearSession();

    emit(const AuthState.unauthenticated());
  }

  // ─────────────────────────────────────────────
  // MANUAL REFRESH
  // ─────────────────────────────────────────────
  Future<void> _onRefresh(
      AuthTokenRefreshNeeded event,
      Emitter<AuthState> emit,
      ) async {
    final refreshed = await _tryRefreshToken();

    if (!refreshed) {
      await _clearSession();
      emit(const AuthState.unauthenticated());
    }
  }

  // ════════════════════════════════════════════
  // PRIVATE HELPERS
  // ════════════════════════════════════════════

  /// Save session
  Future<void> _saveSession(AuthResponseEntity result) async {
    final prefs = P3Prefs.i;

    final expiry =
        DateTime.now().millisecondsSinceEpoch + (3000 * 1000);

    await Future.wait([
      prefs.setAuthToken(result.accessToken!),
      prefs.setRefreshToken(result.refreshToken!),
      prefs.setTokenExpiry(expiry),
      prefs.setUserJson(jsonEncode(result.toJson())), // ✅ FIXED
    ]);

    _startTokenPolling(); // ✅ START POLLING
  }

  /// Clear session
  Future<void> _clearSession() async {
    _refreshTimer?.cancel();
    await P3Prefs.i.clearAll();
  }

  /// Retry wrapper
  Future<T> _withRetry<T>(
      Future<T> Function() fn, {
        int maxAttempts = 2,
      }) async {
    int attempt = 0;

    while (true) {
      try {
        return await fn();
      } catch (e) {
        attempt++;

        if (attempt >= maxAttempts) rethrow;

        await Future.delayed(Duration(seconds: attempt));
      }
    }
  }

  /// Try refresh token
  Future<bool> _tryRefreshToken() async {
    final refresh = P3Prefs.i.refreshToken;

    if (refresh == null) return false;

    try {
      final result = await _repo.refreshUser(rToken: refresh);

      await _saveSession(result);

      return true;
    } catch (_) {
      return false;
    }
  }

  /// 🔥 SMART POLLING BASED ON EXPIRY
  void _startTokenPolling() {
    _refreshTimer?.cancel();

    final expiry = P3Prefs.i.tokenExpiry;
    if (expiry == null) return;

    final now = DateTime.now().millisecondsSinceEpoch;

    /// Refresh 1 min before expiry
    final refreshTime = expiry - now - 60000;

    if (refreshTime <= 0) {
      add(AuthTokenRefreshNeeded());
      return;
    }

    _refreshTimer = Timer(Duration(milliseconds: refreshTime), () {
      add(AuthTokenRefreshNeeded());
    });
  }
}