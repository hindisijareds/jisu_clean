import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  static const _kLoggedIn = 'auth_logged_in';
  static const _kName = 'auth_name';
  static const _kEmail = 'auth_email';

  bool _loading = false;
  bool _loggedIn = false;
  String _name = '';
  String _email = '';

  bool get loading => _loading;
  bool get loggedIn => _loggedIn;
  String get name => _name;
  String get email => _email;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _loggedIn = prefs.getBool(_kLoggedIn) ?? false;
    _name = prefs.getString(_kName) ?? '';
    _email = prefs.getString(_kEmail) ?? '';
    notifyListeners();
  }

  Future<bool> login({required String email, required String password}) async {
    _loading = true;
    notifyListeners();

    // Mock delay (micro-interaction)
    await Future.delayed(const Duration(milliseconds: 450));

    // Mock auth rule: any email+password works
    final ok = email.isNotEmpty && password.isNotEmpty;

    if (ok) {
      final prefs = await SharedPreferences.getInstance();
      _loggedIn = true;
      _email = email;
      _name = _name.isNotEmpty ? _name : 'Jisu Customer';

      await prefs.setBool(_kLoggedIn, true);
      await prefs.setString(_kEmail, _email);
      await prefs.setString(_kName, _name);
    }

    _loading = false;
    notifyListeners();
    return ok;
  }

  Future<void> signup({required String name, required String email, required String password}) async {
    _loading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 450));

    final prefs = await SharedPreferences.getInstance();
    _loggedIn = true;
    _name = name;
    _email = email;

    await prefs.setBool(_kLoggedIn, true);
    await prefs.setString(_kName, _name);
    await prefs.setString(_kEmail, _email);

    _loading = false;
    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kLoggedIn, false);

    _loggedIn = false;
    notifyListeners();
  }
}
