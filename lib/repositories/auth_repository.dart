import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_app/models/user.dart';

class AuthRepository {
  AuthRepository._();
  static final AuthRepository instance = AuthRepository._();

  static const String _prefsUserKey = 'auth_users_v1';
  static const String _prefsCurrentKey = 'auth_current_v1';

  SharedPreferences? _prefs;
  final Map<String, String> _users = {}; // email -> password
  String? _currentEmail;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    final rawUsers = _prefs?.getString(_prefsUserKey);
    if (rawUsers != null) {
      final decoded = json.decode(rawUsers) as Map<String, dynamic>;
      _users.clear();
      decoded.forEach((k, v) => _users[k] = v as String);
    }
    _currentEmail = _prefs?.getString(_prefsCurrentKey);
  }

  Future<bool> signup(String email, String password) async {
    if (_users.containsKey(email)) return false;
    _users[email] = password;
    await _saveUsers();
    _currentEmail = email;
    await _prefs?.setString(_prefsCurrentKey, email);
    return true;
  }

  Future<bool> login(String email, String password) async {
    final pw = _users[email];
    if (pw == null) return false;
    if (pw != password) return false;
    _currentEmail = email;
    await _prefs?.setString(_prefsCurrentKey, email);
    return true;
  }

  Future<void> logout() async {
    _currentEmail = null;
    await _prefs!.remove(_prefsCurrentKey);
  }

  User? get currentUser =>
      _currentEmail == null ? null : User(email: _currentEmail!);

  Future<void> _saveUsers() async {
    final encoded = json.encode(_users);
    await _prefs?.setString(_prefsUserKey, encoded);
  }
}
