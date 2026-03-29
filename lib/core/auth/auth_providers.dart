import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart' show ChangeNotifierProvider;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'auth_service.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(const FlutterSecureStorage());
});

final authControllerProvider = ChangeNotifierProvider<AuthController>((ref) {
  final controller = AuthController(ref.read(authServiceProvider));
  controller.bootstrap();
  return controller;
});

final authUsersProvider = FutureProvider<List<AppUser>>((ref) {
  return ref.watch(authServiceProvider).listUsers();
});

class AuthController extends ChangeNotifier {
  AuthController(this._service);

  final AuthService _service;
  bool _disposed = false;

  bool initialized = false;
  UserSession? currentUser;
  String? error;

  Future<void> bootstrap() async {
    await _service.init();
    if (_disposed) return;
    currentUser = await _service.getCurrentSession();
    if (_disposed) return;
    initialized = true;
    _safeNotify();
  }

  Future<bool> signIn(String username, String password) async {
    error = null;
    final session = await _service.signIn(username, password);
    if (session == null) {
      error = 'Invalid credentials';
      _safeNotify();
      return false;
    }
    currentUser = session;
    _safeNotify();
    return true;
  }

  Future<bool> signInWithGoogle() async {
    error = null;
    try {
      final session = await _service.signInWithGoogle();
      if (session == null) {
        error = 'Google sign-in was cancelled';
        _safeNotify();
        return false;
      }
      currentUser = session;
      _safeNotify();
      return true;
    } catch (e) {
      error = 'Google sign-in failed: $e';
      _safeNotify();
      return false;
    }
  }

  Future<bool> signInDemo() async {
    error = null;
    final session = await _service.signInDemo();
    if (session == null) {
      error = 'Unable to start demo';
      _safeNotify();
      return false;
    }
    currentUser = session;
    _safeNotify();
    return true;
  }

  Future<void> signOut() async {
    await _service.signOut();
    currentUser = null;
    _safeNotify();
  }

  Future<bool> createUser({
    required String username,
    required String password,
    required String role,
  }) async {
    final ok = await _service.createUser(username: username, password: password, role: role);
    _safeNotify();
    return ok;
  }

  Future<bool> deleteUser(String username) async {
    final ok = await _service.deleteUser(username);
    _safeNotify();
    return ok;
  }

  void _safeNotify() {
    if (_disposed) return;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}


