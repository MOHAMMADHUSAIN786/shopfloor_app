import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthState {
  final bool isLoggedIn;
  final String email;
  final String role;

  AuthState({
    required this.isLoggedIn,
    this.email = '',
    this.role = '',
  });
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState(isLoggedIn: false)) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString('email');
    final role = prefs.getString('role');

    if (email != null && role != null) {
      state = AuthState(isLoggedIn: true, email: email, role: role);
    }
  }

  Future<void> login(String email, String role) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('email', email);
    await prefs.setString('role', role);

    state = AuthState(isLoggedIn: true, email: email, role: role);
  }
}

final authProvider =
StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
