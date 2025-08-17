import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthProvider with ChangeNotifier {
  final SupabaseClient _supabase = Supabase.instance.client;
  bool _isAuthenticated = false;
  String? _error;
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;
  String? get error => _error;

  AuthProvider() {
    _supabase.auth.onAuthStateChange.listen((event) {
      _isAuthenticated = event.session != null;
      notifyListeners();
    });
  }

  Future<void> signIn(String email, String password) async {
    try {
      _error = null;
      notifyListeners();

      await _supabase.auth.signInWithPassword(email: email, password: password);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> signUp(String email, String password) async {
    try {
      _error = null;
      _isLoading = true;
      notifyListeners();

      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {'email_confirm': true}, 
      );

      if (response.session != null) {
        _isAuthenticated = true;
      } else if (response.user?.identities?.isEmpty ?? true) {
        _error = 'User already registered';
      } else {
        _error = 'Registration requires email confirmation';
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    try {
      await _supabase.auth.signOut();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }
}
