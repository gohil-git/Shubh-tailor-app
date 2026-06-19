import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../data/models/user.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

class _StoredUser {
  final AppUser user;
  final String password;

  _StoredUser(this.user, this.password);

  Map<String, dynamic> toJson() => {
        'user': user.toJson(),
        'password': password,
      };

  factory _StoredUser.fromJson(Map<String, dynamic> json) => _StoredUser(
        AppUser.fromJson(json['user'] as Map<String, dynamic>),
        json['password'] as String,
      );
}

/// Mock authentication backed by `shared_preferences`.
///
/// Ships with a seeded admin and demo customer so the app is usable offline.
class AuthProvider extends ChangeNotifier {
  static const _usersKey = 'users_v1';
  static const _sessionKey = 'session_user_id_v1';

  final _uuid = const Uuid();
  final Map<String, _StoredUser> _users = {};

  AuthStatus _status = AuthStatus.unknown;
  AppUser? _current;
  bool _ready = false;

  AuthStatus get status => _status;
  AppUser? get user => _current;
  bool get isAuthenticated => _status == AuthStatus.authenticated;
  bool get isAdmin => _current?.isAdmin ?? false;
  bool get isReady => _ready;

  AuthProvider() {
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_usersKey);
    if (raw != null) {
      try {
        final map = jsonDecode(raw) as Map<String, dynamic>;
        map.forEach((email, value) {
          _users[email] = _StoredUser.fromJson(value as Map<String, dynamic>);
        });
      } catch (_) {/* ignore */}
    }
    _seedDefaults();

    final sessionId = prefs.getString(_sessionKey);
    if (sessionId != null) {
      for (final stored in _users.values) {
        if (stored.user.id == sessionId) {
          _current = stored.user;
          break;
        }
      }
    }
    _status = _current != null
        ? AuthStatus.authenticated
        : AuthStatus.unauthenticated;
    _ready = true;
    notifyListeners();
  }

  void _seedDefaults() {
    if (!_users.containsKey('admin@shubh.com')) {
      _users['admin@shubh.com'] = _StoredUser(
        AppUser(
          id: 'u_admin',
          name: 'Shop Owner',
          email: 'admin@shubh.com',
          phone: '9000000000',
          isAdmin: true,
        ),
        'admin123',
      );
    }
    if (!_users.containsKey('priya@example.com')) {
      _users['priya@example.com'] = _StoredUser(
        AppUser(
          id: 'u_demo',
          name: 'Priya Sharma',
          email: 'priya@example.com',
          phone: '9876543210',
        ),
        'priya123',
      );
    }
  }

  Future<String?> login(String email, String password) async {
    final key = email.trim().toLowerCase();
    final stored = _users[key];
    if (stored == null) return 'No account found for this email.';
    if (stored.password != password) return 'Incorrect password.';
    _current = stored.user;
    _status = AuthStatus.authenticated;
    await _saveSession();
    notifyListeners();
    return null;
  }

  Future<String?> signup({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final key = email.trim().toLowerCase();
    if (_users.containsKey(key)) return 'An account with this email exists.';
    final user = AppUser(
      id: _uuid.v4(),
      name: name.trim(),
      email: key,
      phone: phone.trim(),
    );
    _users[key] = _StoredUser(user, password);
    _current = user;
    _status = AuthStatus.authenticated;
    await _persistUsers();
    await _saveSession();
    notifyListeners();
    return null;
  }

  Future<void> updateProfile({String? name, String? phone}) async {
    if (_current == null) return;
    final updated = _current!.copyWith(name: name, phone: phone);
    _current = updated;
    _users[updated.email] = _StoredUser(
      updated,
      _users[updated.email]?.password ?? '',
    );
    await _persistUsers();
    notifyListeners();
  }

  Future<void> logout() async {
    _current = null;
    _status = AuthStatus.unauthenticated;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
    notifyListeners();
  }

  Future<void> _saveSession() async {
    final prefs = await SharedPreferences.getInstance();
    if (_current != null) {
      await prefs.setString(_sessionKey, _current!.id);
    }
  }

  Future<void> _persistUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final map = _users.map((k, v) => MapEntry(k, v.toJson()));
    await prefs.setString(_usersKey, jsonEncode(map));
  }
}
