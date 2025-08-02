import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  
  User? _user;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  bool get isLoggedIn => _user != null;
  bool get isLoading => _isLoading;
  String? get error => _error;

  AuthProvider() {
    // Listen to auth state changes
    _auth.authStateChanges().listen((User? user) {
      _user = user;
      notifyListeners();
    });
  }

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void setError(String? error) {
    _error = error;
    notifyListeners();
  }

  Future<bool> signIn(String email, String password) async {
    try {
      setLoading(true);
      setError(null);
      
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      _user = result.user;
      setLoading(false);
      return true;
    } on FirebaseAuthException catch (e) {
      setLoading(false);
      switch (e.code) {
        case 'user-not-found':
          setError('No user found with this email.');
          break;
        case 'wrong-password':
          setError('Wrong password provided.');
          break;
        case 'invalid-email':
          setError('The email address is not valid.');
          break;
        case 'user-disabled':
          setError('This user account has been disabled.');
          break;
        default:
          setError('An error occurred. Please try again.');
      }
      return false;
    } catch (e) {
      setLoading(false);
      setError('An unexpected error occurred.');
      return false;
    }
  }

  Future<bool> signUp(String email, String password) async {
    try {
      setLoading(true);
      setError(null);
      
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      _user = result.user;
      setLoading(false);
      return true;
    } on FirebaseAuthException catch (e) {
      setLoading(false);
      switch (e.code) {
        case 'weak-password':
          setError('The password provided is too weak.');
          break;
        case 'email-already-in-use':
          setError('An account already exists with this email.');
          break;
        case 'invalid-email':
          setError('The email address is not valid.');
          break;
        default:
          setError('An error occurred. Please try again.');
      }
      return false;
    } catch (e) {
      setLoading(false);
      setError('An unexpected error occurred.');
      return false;
    }
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut();
      _user = null;
      notifyListeners();
    } catch (e) {
      setError('Error signing out.');
    }
  }

  Future<bool> resetPassword(String email) async {
    try {
      setLoading(true);
      setError(null);
      
      await _auth.sendPasswordResetEmail(email: email);
      setLoading(false);
      return true;
    } on FirebaseAuthException catch (e) {
      setLoading(false);
      switch (e.code) {
        case 'user-not-found':
          setError('No user found with this email.');
          break;
        case 'invalid-email':
          setError('The email address is not valid.');
          break;
        default:
          setError('An error occurred. Please try again.');
      }
      return false;
    } catch (e) {
      setLoading(false);
      setError('An unexpected error occurred.');
      return false;
    }
  }
}
