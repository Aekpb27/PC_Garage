import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/sheets_api.dart';

class AuthController extends ChangeNotifier {
  final SheetsApi api;

  AuthController(this.api);

  bool _loading = false;
  User? _user;
  String? _error;

  bool get loading => _loading;
  User? get user => _user;
  String? get error => _error;
  bool get isLoggedIn => _user != null;

  // ทดสอบ API connection
  Future<bool> testConnection() async {
    print('📱 [AUTH] Testing API connection...');
    try {
      final result = await api.ping();
      print('✅ [AUTH] API connection OK: $result');
      return result['ok'] == true;
    } catch (e) {
      print('❌ [AUTH] API connection failed: $e');
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    print('📱 [AUTH] Starting login for: $email');

    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await api.login(email: email, password: password);
      print('📱 [AUTH] API Response: $result');

      if (result['ok'] == true) {
        _user = User.fromJson(result['user']);
        print('✅ [AUTH] Login successful: ${_user?.name}');
        _loading = false;
        notifyListeners();
        return true;
      } else {
        _error = result['message'] ?? 'Login failed';
        print('⚠️ [AUTH] Login failed: $_error');
        _loading = false;
        notifyListeners();
        return false;
      }
    } catch (e, stackTrace) {
      _error = e.toString();
      print('❌ [AUTH] Exception during login: $e');
      print('❌ [AUTH] StackTrace: $stackTrace');
      _loading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register({
    required String email,
    required String password,
    required String name,
    String? phone,
  }) async {
    print('📱 [AUTH] Starting registration for: $email');

    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await api.register(
        email: email,
        password: password,
        name: name,
        phone: phone,
      );
      print('📱 [AUTH] Register Response: $result');

      if (result['ok'] == true) {
        print('✅ [AUTH] Registration successful');
        _loading = false;
        notifyListeners();
        return true;
      } else {
        _error = result['message'] ?? 'Registration failed';
        print('⚠️ [AUTH] Registration failed: $_error');
        _loading = false;
        notifyListeners();
        return false;
      }
    } catch (e, stackTrace) {
      _error = e.toString();
      print('❌ [AUTH] Exception during registration: $e');
      print('❌ [AUTH] StackTrace: $stackTrace');
      _loading = false;
      notifyListeners();
      return false;
    }
  }

  void logout() {
    print('📱 [AUTH] Logging out user: ${_user?.email}');
    _user = null;
    notifyListeners();
  }
}
