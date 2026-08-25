import 'dart:async';

import 'package:evently2/features/models/app_user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:evently2/core/utils/firebase_utils.dart';

class AuthProvider extends ChangeNotifier {
  AppUser? _currentUser;
  bool _isLoading = false;
  AuthErrorCode? _errorCode;

  bool _isResolvingSession = true;

  StreamSubscription<User?>? _authSubscription;

  AuthProvider() {
    _listenToAuthState();
  }

  AppUser? get currentUser => _currentUser;

  bool get isLoggedIn => _currentUser != null;
  bool get isResolvingSession => _isResolvingSession;
  bool get isLoading => _isLoading;

  AuthErrorCode? get errorCode => _errorCode;

  void _listenToAuthState() {
    _authSubscription = FirebaseUtils.authStateChanges().listen((user) async {
      if (user == null) {
        _currentUser = null;
        _isResolvingSession = false;
        notifyListeners();
        return;
      }

      final profile = await FirebaseUtils.readUserProfile(user.uid);
      _currentUser =
          profile ?? AppUser(id: user.uid, name: '', email: user.email ?? '');
      _isResolvingSession = false;
      notifyListeners();
    });
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorCode = null;
    notifyListeners();

    try {
      final user = await FirebaseUtils.register(
        name: name,
        email: email,
        password: password,
      );
      _currentUser = user;
      _isResolvingSession = false;
      return true;
    } on FirebaseAuthException catch (e) {
      _errorCode = FirebaseUtils.authErrorCode(e);
      return false;
    } catch (e) {
      _errorCode = AuthErrorCode.unknown;
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> login({required String email, required String password}) async {
    _isLoading = true;
    _errorCode = null;
    notifyListeners();

    try {
      final user = await FirebaseUtils.login(email: email, password: password);
      if (user != null) {
        _currentUser = user;
        _isResolvingSession = false;
      }
      return true;
    } on FirebaseAuthException catch (e) {
      _errorCode = FirebaseUtils.authErrorCode(e);
      return false;
    } catch (e) {
      _errorCode = AuthErrorCode.unknown;
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> sendPasswordReset(String email) async {
    _isLoading = true;
    _errorCode = null;
    notifyListeners();

    try {
      await FirebaseUtils.sendPasswordReset(email);
      return true;
    } on FirebaseAuthException catch (e) {
      _errorCode = FirebaseUtils.authErrorCode(e);
      return false;
    } catch (e) {
      _errorCode = AuthErrorCode.unknown;
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> logout() async {
    _isLoading = true;
    _errorCode = null;
    notifyListeners();

    try {
      await FirebaseUtils.logout();
      return true;
    } on FirebaseAuthException catch (e) {
      _errorCode = FirebaseUtils.authErrorCode(e);
      return false;
    } catch (e) {
      _errorCode = AuthErrorCode.unknown;
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }
}
