import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AppUser {
  AppUser({
    required this.username,
    required this.passwordHash,
    required this.role,
    required this.tenantKey,
    this.displayName,
    this.email,
    this.authProvider = 'local',
    this.googleId,
  });

  final String username;
  final String passwordHash;
  final String role;
  final String tenantKey;
  final String? displayName;
  final String? email;
  final String authProvider;
  final String? googleId;

  bool get isGoogleAccount => authProvider == 'google';

  Map<String, dynamic> toJson() => {
        'username': username,
        'passwordHash': passwordHash,
        'role': role,
        'tenantKey': tenantKey,
        'displayName': displayName,
        'email': email,
        'authProvider': authProvider,
        'googleId': googleId,
      };

  factory AppUser.fromJson(Map<String, dynamic> json) => AppUser(
        username: json['username'] as String,
        passwordHash: (json['passwordHash'] as String?) ?? '',
        role: (json['role'] as String?) ?? 'user',
        tenantKey: (json['tenantKey'] as String?) ?? (json['username'] as String),
        displayName: json['displayName'] as String?,
        email: json['email'] as String?,
        authProvider: (json['authProvider'] as String?) ?? 'local',
        googleId: json['googleId'] as String?,
      );

  AppUser copyWith({
    String? username,
    String? passwordHash,
    String? role,
    String? tenantKey,
    String? displayName,
    String? email,
    String? authProvider,
    String? googleId,
  }) {
    return AppUser(
      username: username ?? this.username,
      passwordHash: passwordHash ?? this.passwordHash,
      role: role ?? this.role,
      tenantKey: tenantKey ?? this.tenantKey,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      authProvider: authProvider ?? this.authProvider,
      googleId: googleId ?? this.googleId,
    );
  }
}

class UserSession {
  UserSession({
    required this.username,
    required this.role,
    required this.tenantKey,
    this.displayName,
    this.email,
    this.authProvider = 'local',
  });

  final String username;
  final String role;
  final String tenantKey;
  final String? displayName;
  final String? email;
  final String authProvider;

  String get label {
    final d = displayName?.trim();
    if (d != null && d.isNotEmpty) return d;
    return username;
  }

  bool get isGoogleAccount => authProvider == 'google';

  Map<String, dynamic> toJson() => {
        'username': username,
      };

  factory UserSession.fromUser(AppUser user) {
    return UserSession(
      username: user.username,
      role: user.role,
      tenantKey: user.tenantKey,
      displayName: user.displayName,
      email: user.email,
      authProvider: user.authProvider,
    );
  }
}

class AuthService {
  AuthService(this._storage)
      : _googleSignIn = GoogleSignIn(
          scopes: const <String>['email'],
        );

  final FlutterSecureStorage _storage;
  final GoogleSignIn _googleSignIn;

  static const _usersKey = 'pfm_users_v1';
  static const _sessionKey = 'pfm_current_user_v1';

  Future<void> init() async {
    final existing = await _storage.read(key: _usersKey);
    if (existing != null && existing.isNotEmpty) return;

    final seeded = [
      AppUser(
        username: 'admin',
        passwordHash: _hash('admin1234'),
        role: 'admin',
        tenantKey: 'admin',
        displayName: 'Admin',
        email: 'admin@local',
        authProvider: 'local',
      ),
      AppUser(
        username: 'dummy',
        passwordHash: _hash('dummy1234'),
        role: 'user',
        tenantKey: 'dummy',
        displayName: 'dummy',
        email: 'dummy@local',
        authProvider: 'local',
      ),
      AppUser(
        username: 'demo',
        passwordHash: '',
        role: 'demo',
        tenantKey: 'demo',
        displayName: 'Demo User',
        email: 'demo@local',
        authProvider: 'demo',
      ),
    ];

    await _storage.write(
      key: _usersKey,
      value: jsonEncode(seeded.map((e) => e.toJson()).toList()),
    );
  }

  Future<UserSession?> getCurrentSession() async {
    final raw = await _storage.read(key: _sessionKey);
    if (raw == null || raw.isEmpty) return null;

    String username;
    if (raw.trimLeft().startsWith('{')) {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      username = (decoded['username'] as String?) ?? '';
    } else {
      username = raw;
    }
    if (username.isEmpty) return null;

    final users = await _readUsers();
    final found = users.where((u) => u.username == username).firstOrNull;
    if (found == null) return null;
    return UserSession.fromUser(found);
  }

  Future<UserSession?> signIn(String username, String password) async {
    final users = await _readUsers();
    final found = users
        .where((u) => u.username.toLowerCase() == username.toLowerCase())
        .firstOrNull;
    if (found == null) return null;
    if (found.passwordHash.isEmpty) return null;
    if (found.passwordHash != _hash(password)) return null;

    await _storage.write(
      key: _sessionKey,
      value: jsonEncode(UserSession.fromUser(found).toJson()),
    );
    return UserSession.fromUser(found);
  }

  Future<UserSession?> signInWithGoogle() async {
    final account = await _googleSignIn.signIn();
    if (account == null) return null;
    try {
      final auth = await account.authentication;
      if (auth.idToken != null || auth.accessToken != null) {
        final credential = fb.GoogleAuthProvider.credential(
          idToken: auth.idToken,
          accessToken: auth.accessToken,
        );
        await fb.FirebaseAuth.instance.signInWithCredential(credential);
      }
    } catch (_) {
      // Keep local-first sign-in working even when Firebase config is not yet attached.
    }

    final users = await _readUsers();
    final username = account.email.toLowerCase();
    final idx = users.indexWhere((u) => u.username == username);
    final tenantKey = 'g_${_sanitizeTenant(account.id)}';

    if (idx == -1) {
      users.add(
        AppUser(
          username: username,
          passwordHash: '',
          role: 'user',
          tenantKey: tenantKey,
          displayName: account.displayName ?? account.email.split('@').first,
          email: account.email,
          authProvider: 'google',
          googleId: account.id,
        ),
      );
    } else {
      users[idx] = users[idx].copyWith(
        tenantKey: tenantKey,
        displayName: account.displayName ?? users[idx].displayName,
        email: account.email,
        authProvider: 'google',
        googleId: account.id,
      );
    }

    await _storage.write(
      key: _usersKey,
      value: jsonEncode(users.map((e) => e.toJson()).toList()),
    );

    final active = users.where((u) => u.username == username).first;
    await _storage.write(
      key: _sessionKey,
      value: jsonEncode(UserSession.fromUser(active).toJson()),
    );
    return UserSession.fromUser(active);
  }

  Future<UserSession?> signInDemo() async {
    final users = await _readUsers();
    var demoUser = users.where((u) => u.username == 'demo').firstOrNull;
    if (demoUser == null) {
      demoUser = AppUser(
        username: 'demo',
        passwordHash: '',
        role: 'demo',
        tenantKey: 'demo',
        displayName: 'Demo User',
        email: 'demo@local',
        authProvider: 'demo',
      );
      users.add(demoUser);
      await _storage.write(
        key: _usersKey,
        value: jsonEncode(users.map((e) => e.toJson()).toList()),
      );
    }
    final session = UserSession.fromUser(demoUser);
    await _storage.write(key: _sessionKey, value: jsonEncode(session.toJson()));
    return session;
  }

  Future<void> signOut() async {
    await _storage.delete(key: _sessionKey);
    try {
      await fb.FirebaseAuth.instance.signOut();
    } catch (_) {
      // Ignore if Firebase is not initialized.
    }
    try {
      await _googleSignIn.signOut();
    } catch (_) {
      // Ignore silent sign-out failures on local-only mode.
    }
  }

  Future<List<AppUser>> listUsers() => _readUsers();

  Future<bool> createUser({
    required String username,
    required String password,
    required String role,
  }) async {
    final users = await _readUsers();
    final exists = users.any(
      (u) => u.username.toLowerCase() == username.toLowerCase(),
    );
    if (exists) return false;
    users.add(
      AppUser(
        username: username,
        passwordHash: _hash(password),
        role: role,
        tenantKey: username.toLowerCase(),
        displayName: username,
        email: '$username@local',
        authProvider: 'local',
      ),
    );
    await _storage.write(
      key: _usersKey,
      value: jsonEncode(users.map((e) => e.toJson()).toList()),
    );
    return true;
  }

  Future<bool> deleteUser(String username) async {
    final users = await _readUsers();
    final filtered = users
        .where((u) => u.username.toLowerCase() != username.toLowerCase())
        .toList();
    if (filtered.length == users.length) return false;
    await _storage.write(
      key: _usersKey,
      value: jsonEncode(filtered.map((e) => e.toJson()).toList()),
    );
    final activeRaw = await _storage.read(key: _sessionKey);
    if (activeRaw != null) {
      final activeUser = activeRaw.trimLeft().startsWith('{')
          ? ((jsonDecode(activeRaw) as Map<String, dynamic>)['username'] as String?)
          : activeRaw;
      if ((activeUser ?? '').toLowerCase() == username.toLowerCase()) {
        await _storage.delete(key: _sessionKey);
      }
    }
    return true;
  }

  Future<List<AppUser>> _readUsers() async {
    final raw = await _storage.read(key: _usersKey);
    if (raw == null || raw.isEmpty) return [];
    final decoded = (jsonDecode(raw) as List<dynamic>)
        .map((e) => AppUser.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
    return decoded;
  }

  String _hash(String plain) => sha256.convert(utf8.encode(plain)).toString();

  String _sanitizeTenant(String input) {
    return input.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
  }
}

extension _FirstOrNull<E> on Iterable<E> {
  E? get firstOrNull => isEmpty ? null : first;
}
