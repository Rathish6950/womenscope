import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

enum AuthStatus { unauthenticated, guest, authenticated }

class AuthUser {
  const AuthUser({
    required this.id,
    required this.name,
    required this.email,
  });

  final String id;
  final String name;
  final String email;
}

class AuthState {
  const AuthState({
    this.status = AuthStatus.unauthenticated,
    this.user,
    this.isLoading = false,
    this.errorMessage,
  });

  final AuthStatus status;
  final AuthUser? user;
  final bool isLoading;
  final String? errorMessage;

  bool get isGuest => status == AuthStatus.guest;
  bool get isAuthenticated => status == AuthStatus.authenticated;

  AuthState copyWith({
    AuthStatus? status,
    AuthUser? user,
    bool clearUser = false,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: clearUser ? null : (user ?? this.user),
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier(this._secureStorage) : super(const AuthState()) {
    _restoreSession();
  }

  final FlutterSecureStorage _secureStorage;

  static const String _tokenKey = 'ws_auth_token';
  static const String _emailKey = 'ws_auth_email';
  static const String _nameKey = 'ws_auth_name';

  Future<void> _restoreSession() async {
    final token = await _secureStorage.read(key: _tokenKey);
    final email = await _secureStorage.read(key: _emailKey);
    final name = await _secureStorage.read(key: _nameKey);

    if (token != null && email != null) {
      state = AuthState(
        status: AuthStatus.authenticated,
        user: AuthUser(
          id: token,
          name: name ?? 'WomenScope Member',
          email: email,
        ),
      );
    }
  }

  void continueAsGuest() {
    state = const AuthState(status: AuthStatus.guest);
  }

  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    await Future<void>.delayed(const Duration(milliseconds: 500));

    final normalizedEmail = email.trim().toLowerCase();
    final derivedName = normalizedEmail.split('@').first;
    final token = 'ws_${DateTime.now().millisecondsSinceEpoch}';

    await _secureStorage.write(key: _tokenKey, value: token);
    await _secureStorage.write(key: _emailKey, value: normalizedEmail);
    await _secureStorage.write(key: _nameKey, value: derivedName);

    state = AuthState(
      status: AuthStatus.authenticated,
      user: AuthUser(
        id: token,
        name: derivedName,
        email: normalizedEmail,
      ),
    );
    return true;
  }

  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    await Future<void>.delayed(const Duration(milliseconds: 500));

    final cleanName = name.trim();
    final normalizedEmail = email.trim().toLowerCase();
    final token = 'ws_${DateTime.now().millisecondsSinceEpoch}';

    await _secureStorage.write(key: _tokenKey, value: token);
    await _secureStorage.write(key: _emailKey, value: normalizedEmail);
    await _secureStorage.write(key: _nameKey, value: cleanName);

    state = AuthState(
      status: AuthStatus.authenticated,
      user: AuthUser(
        id: token,
        name: cleanName,
        email: normalizedEmail,
      ),
    );
    return true;
  }

  Future<bool> sendPasswordReset({required String email}) async {
    state = state.copyWith(isLoading: true, clearError: true);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    state = state.copyWith(isLoading: false);
    return true;
  }

  Future<void> signOut() async {
    await _secureStorage.delete(key: _tokenKey);
    await _secureStorage.delete(key: _emailKey);
    await _secureStorage.delete(key: _nameKey);
    state = const AuthState(status: AuthStatus.unauthenticated);
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(const FlutterSecureStorage());
});
