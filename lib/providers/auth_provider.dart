import 'package:flutter/material.dart';

// Removed Firebase imports and service since login is not needed

class AuthProvider extends ChangeNotifier {
  // No authentication logic needed

  bool get isLoggedIn => true; // Always logged in

  // All methods are now no-ops or return defaults

  AuthProvider();

  void setLoading(bool loading) {}

  void setError(String? error) {}

  Future<bool> signIn(String email, String password) async {
    return true;
  }

  Future<bool> signUp(String email, String password) async {
    return true;
  }

  Future<void> signOut() async {}
}
