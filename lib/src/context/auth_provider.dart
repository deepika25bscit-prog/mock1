import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import '../utils/local_storage.dart';

class AppUser {
  final String id;
  final String name;
  final String email;
  final String bio;
  final String joinedAt;

  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.bio = 'Building stronger English sentences every day.',
    required this.joinedAt,
  });

  factory AppUser.fromMap(Map<String, dynamic> map) => AppUser(
        id: map['id'] as String? ?? '',
        name: map['name'] as String? ?? 'Learner',
        email: map['email'] as String? ?? '',
        bio: map['bio'] as String? ?? 'Building stronger English sentences every day.',
        joinedAt: map['joinedAt'] as String? ?? DateTime.now().toIso8601String(),
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'email': email,
        'bio': bio,
        'joinedAt': joinedAt,
      };
}

class AuthResult {
  final bool success;
  final String? error;
  const AuthResult({required this.success, this.error});
}

class AuthProvider extends ChangeNotifier {
  AppUser? _user;
  bool _initialized = false;

  AppUser? get user => _user;
  bool get isAuthenticated => _user != null;
  bool get isInitialized => _initialized;

  String _hashPassword(String password) {
    final bytes = utf8.encode('sentora_salt_2026::$password');
    return sha256.convert(bytes).toString();
  }

  Future<void> initialize() async {
    final session = await LocalStorage.getJsonMap(StorageKeys.session);
    if (session != null && session['id'] != null) {
      _user = AppUser.fromMap(session);
    }
    _initialized = true;
    notifyListeners();
  }

  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final cleanName = name.trim();
    final cleanEmail = email.trim().toLowerCase();

    final users = await LocalStorage.getJsonList(StorageKeys.users);
    final exists = users.any(
      (u) => (u as Map<String, dynamic>)['email']?.toString().toLowerCase() == cleanEmail,
    );
    if (exists) {
      return const AuthResult(
        success: false,
        error: 'An account with this email already exists. Please log in.',
      );
    }

    final newUser = {
      'id': 'u_${DateTime.now().millisecondsSinceEpoch}',
      'name': cleanName,
      'email': cleanEmail,
      'bio': 'Building stronger English sentences every day.',
      'passwordHash': _hashPassword(password),
      'joinedAt': DateTime.now().toIso8601String(),
    };

    users.add(newUser);
    await LocalStorage.setJson(StorageKeys.users, users);

    final sessionUser = AppUser.fromMap(newUser);
    _user = sessionUser;
    await LocalStorage.setJson(StorageKeys.session, sessionUser.toMap());
    notifyListeners();
    return const AuthResult(success: true);
  }

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    final users = await LocalStorage.getJsonList(StorageKeys.users);
    final hash = _hashPassword(password);

    Map<String, dynamic>? found;
    for (final raw in users) {
      final map = raw as Map<String, dynamic>;
      if ((map['email']?.toString().toLowerCase() ?? '') == cleanEmail) {
        found = map;
        break;
      }
    }

    if (found == null) {
      return const AuthResult(
        success: false,
        error: 'No account found with that email. Please register first.',
      );
    }

    if (found['passwordHash'] != hash) {
      return const AuthResult(
        success: false,
        error: 'Incorrect password. Please check and try again.',
      );
    }

    _user = AppUser.fromMap(found);
    await LocalStorage.setJson(StorageKeys.session, _user!.toMap());
    notifyListeners();
    return const AuthResult(success: true);
  }

  Future<void> updateProfile({required String name, required String bio}) async {
    if (_user == null) return;
    final cleanName = name.trim();
    final cleanBio = bio.trim();

    final updated = AppUser(
      id: _user!.id,
      name: cleanName.isEmpty ? _user!.name : cleanName,
      email: _user!.email,
      bio: cleanBio.isEmpty ? _user!.bio : cleanBio,
      joinedAt: _user!.joinedAt,
    );

    final users = await LocalStorage.getJsonList(StorageKeys.users);
    for (var i = 0; i < users.length; i++) {
      final map = users[i] as Map<String, dynamic>;
      if (map['id'] == _user!.id) {
        map['name'] = updated.name;
        map['bio'] = updated.bio;
        users[i] = map;
        break;
      }
    }
    await LocalStorage.setJson(StorageKeys.users, users);
    await LocalStorage.setJson(StorageKeys.session, updated.toMap());
    _user = updated;
    notifyListeners();
  }

  Future<void> logout() async {
    _user = null;
    await LocalStorage.remove(StorageKeys.session);
    notifyListeners();
  }
}
