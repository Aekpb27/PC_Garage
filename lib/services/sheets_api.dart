import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/constants.dart';

class SheetsApi {
  final String endpoint = AppConstants.apiEndpoint;

  // Ping (GET)
  Future<Map<String, dynamic>> ping() async {
    try {
      print('🔵 [PING] Calling: $endpoint?action=ping');

      final res = await http.get(
        Uri.parse('$endpoint?action=ping'),
      ).timeout(const Duration(seconds: 30));

      print('🟢 [PING] Status Code: ${res.statusCode}');
      print('🟢 [PING] Body: ${res.body}');

      // http package ตาม redirect อัตโนมัติแล้ว
      if (res.statusCode != 200) {
        throw Exception('HTTP ${res.statusCode}');
      }

      return jsonDecode(res.body) as Map<String, dynamic>;

    } catch (e, stackTrace) {
      print('❌ [PING EXCEPTION] Error: $e');
      print('❌ [PING EXCEPTION] StackTrace: $stackTrace');
      rethrow;
    }
  }

  // Login (POST with GET fallback after redirect)
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      print('🔵 [LOGIN] Calling: $endpoint');
      print('🔵 [LOGIN] Email: $email');

      final res = await http.post(
        Uri.parse(endpoint),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'action': 'login',
          'email': email,
          'password': password,
        }),
      ).timeout(const Duration(seconds: 30));

      print('🟢 [LOGIN] Status Code: ${res.statusCode}');

      // ถ้า redirect (302/301) ให้เปลี่ยนเป็น GET แทน
      if (res.statusCode == 302 || res.statusCode == 301) {
        final redirectUrl = res.headers['location'];
        if (redirectUrl != null) {
          print('🔄 [LOGIN] Following redirect with GET: $redirectUrl');

          // ⚠️ เปลี่ยนเป็น GET แล้วส่ง params ใน query string
          final uri = Uri.parse(redirectUrl).replace(queryParameters: {
            'action': 'login',
            'email': email,
            'password': password,
          });

          final finalRes = await http.get(uri).timeout(const Duration(seconds: 30));

          print('🟢 [LOGIN REDIRECT GET] Status: ${finalRes.statusCode}');
          print('🟢 [LOGIN REDIRECT GET] Body: ${finalRes.body}');

          if (finalRes.statusCode != 200) {
            throw Exception('HTTP ${finalRes.statusCode}: ${finalRes.body}');
          }

          final jsonResponse = jsonDecode(finalRes.body) as Map<String, dynamic>;
          print('✅ [LOGIN] Success: ${jsonResponse['ok']}');
          return jsonResponse;
        }
      }

      if (res.statusCode != 200) {
        print('🔴 [LOGIN ERROR] HTTP ${res.statusCode}');
        throw Exception('HTTP ${res.statusCode}: ${res.body}');
      }

      final jsonResponse = jsonDecode(res.body) as Map<String, dynamic>;
      print('✅ [LOGIN] Success: ${jsonResponse['ok']}');

      return jsonResponse;

    } catch (e, stackTrace) {
      print('❌ [LOGIN EXCEPTION] Error: $e');
      print('❌ [LOGIN EXCEPTION] StackTrace: $stackTrace');
      rethrow;
    }
  }

  // Register (POST)
  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String name,
    String? phone,
  }) async {
    try {
      print('🔵 [REGISTER] Calling: $endpoint');
      print('🔵 [REGISTER] Email: $email, Name: $name');

      final res = await http.post(
        Uri.parse(endpoint),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'action': 'register',
          'email': email,
          'password': password,
          'name': name,
          'phone': phone ?? '',
        }),
      ).timeout(const Duration(seconds: 30));

      print('🟢 [REGISTER] Status Code: ${res.statusCode}');
      print('🟢 [REGISTER] Body: ${res.body}');

      // Handle redirect
      if (res.statusCode == 302 || res.statusCode == 301) {
        final redirectUrl = res.headers['location'];
        if (redirectUrl != null) {
          print('🔄 [REGISTER] Following redirect to: $redirectUrl');

          final finalRes = await http.post(
            Uri.parse(redirectUrl),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'action': 'register',
              'email': email,
              'password': password,
              'name': name,
              'phone': phone ?? '',
            }),
          ).timeout(const Duration(seconds: 30));

          if (finalRes.statusCode != 200) {
            throw Exception('HTTP ${finalRes.statusCode}: ${finalRes.body}');
          }

          return jsonDecode(finalRes.body) as Map<String, dynamic>;
        }
      }

      if (res.statusCode != 200) {
        throw Exception('HTTP ${res.statusCode}: ${res.body}');
      }

      return jsonDecode(res.body) as Map<String, dynamic>;

    } catch (e, stackTrace) {
      print('❌ [REGISTER EXCEPTION] Error: $e');
      print('❌ [REGISTER EXCEPTION] StackTrace: $stackTrace');
      rethrow;
    }
  }

  // Get Products
  Future<List<dynamic>> getProducts({
    String? category,
    String? brand,
    String? search,
    int limit = 50,
  }) async {
    try {
      final params = <String, String>{
        'action': 'products',
        'limit': limit.toString(),
      };
      if (category != null) params['category'] = category;
      if (brand != null) params['brand'] = brand;
      if (search != null) params['search'] = search;

      print('🔵 [PRODUCTS] Query: $params');

      final uri = Uri.parse(endpoint).replace(queryParameters: params);
      final res = await http.get(uri);

      print('🟢 [PRODUCTS] Status: ${res.statusCode}');

      if (res.statusCode != 200) {
        throw Exception('HTTP ${res.statusCode}');
      }

      final json = jsonDecode(res.body) as Map<String, dynamic>;
      return (json['products'] as List?) ?? [];

    } catch (e, stackTrace) {
      print('❌ [PRODUCTS EXCEPTION] Error: $e');
      print('❌ [PRODUCTS EXCEPTION] StackTrace: $stackTrace');
      rethrow;
    }
  }
}
