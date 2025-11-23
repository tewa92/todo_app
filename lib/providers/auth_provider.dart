import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:todo_app/models/user.dart';
import 'package:todo_app/repositories/auth_repository.dart';

final authProvider = StateNotifierProvider<AuthController, User?>(
  (ref) => AuthController(),
);

class AuthController extends StateNotifier<User?> {
  AuthController() : super(AuthRepository.instance.currentUser);

  Future<bool> signup(String email, String password) async {
    final ok = await AuthRepository.instance.signup(email, password);
    if (ok) state = AuthRepository.instance.currentUser;
    return ok;
  }

  Future<bool> login(String email, String password) async {
    final ok = await AuthRepository.instance.login(email, password);
    if (ok) state = AuthRepository.instance.currentUser;
    return ok;
  }

  Future<void> logout() async {
    // Clear the current user on logout and take to signin page
    await AuthRepository.instance.logout();
    state = null;
  }
}
