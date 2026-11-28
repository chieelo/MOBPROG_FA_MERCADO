import 'app_user.dart';

class AuthStore {
  AuthStore._();

  static final AuthStore instance = AuthStore._();

  final Map<String, AppUser> _accounts = {
    'demo@fa6.app': const AppUser(
      name: 'Demo User',
      email: 'demo@fa6.app',
      password: 'password123',
    ),
  };

  AppUser? login(String email, String password) {
    final user = _accounts[email.trim().toLowerCase()];
    if (user == null || user.password != password) return null;
    return user;
  }

  String? register({
    required String name,
    required String email,
    required String password,
  }) {
    final normalizedEmail = email.trim().toLowerCase();
    if (_accounts.containsKey(normalizedEmail)) {
      return 'An account with this email already exists.';
    }

    _accounts[normalizedEmail] = AppUser(
      name: name.trim(),
      email: normalizedEmail,
      password: password,
    );
    return null;
  }
}
