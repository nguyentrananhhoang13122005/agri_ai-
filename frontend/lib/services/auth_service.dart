// Copyright (c) 2025 CuongKenn and ICTU-OpenAgri Contributors
// Licensed under the MIT License. See LICENSE file in the project root for full license information.

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/api_config.dart';
import '../models/user.dart';
import 'api_service.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final ApiService _apiService = ApiService();
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
    // serverClientId is the Web Application client ID from Google Cloud Console.
    // It is required for the idToken to be included in the sign-in result.
    // Pass via: flutter run --dart-define=GOOGLE_CLIENT_ID=<your-web-client-id>
    serverClientId: ApiConfig.googleWebClientId.isNotEmpty
        ? ApiConfig.googleWebClientId
        : null,
  );

  User? _currentUser;
  User? get currentUser => _currentUser;

  static const String _tokenKey = 'auth_token';

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  // Try to auto login with saved token
  Future<bool> tryAutoLogin() async {
    try {
      final token = await getToken();
      if (token == null) return false;

      await _fetchCurrentUser();
      return true;
    } catch (e) {
      // Token might be invalid or expired
      await logout();
      return false;
    }
  }

  Future<void> logout() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    // Sign out from Google if signed in (gracefully skip on unsupported platforms)
    try {
      if (await _googleSignIn.isSignedIn()) {
        await _googleSignIn.signOut();
      }
    } on MissingPluginException {
      // google_sign_in not available on this platform (e.g. Windows desktop)
    } catch (_) {
      // ignore other google sign-in errors during logout
    }
  }

  // Login - supports email
  Future<User> login(String email, String password) async {
    try {
      // 1. Login to get token
      final response = await _apiService.client.post(
        '/users/login',
        data: {
          'username': email, // OAuth2 expects 'username' field
          'password': password,
        },
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
        ),
      );

      final token = response.data['access_token'];
      await _saveToken(token);

      // 2. Get user info
      return await _fetchCurrentUser();
    } catch (e) {
      if (e is DioException) {
        throw Exception(e.response?.data['detail'] ?? 'Đăng nhập thất bại');
      }
      throw Exception('Đăng nhập thất bại: ${e.toString()}');
    }
  }

  Future<User> _fetchCurrentUser() async {
    try {
      final token = await getToken();
      if (token == null) throw Exception('No token found');

      final response = await _apiService.client.get(
        '/users/me',
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );

      _currentUser = User.fromJson(response.data);
      return _currentUser!;
    } catch (e) {
      throw Exception('Failed to fetch user info: $e');
    }
  }

  // Register new user
  Future<User> register({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    try {
      // ignore: unused_local_variable
      final response = await _apiService.client.post(
        '/users/register',
        data: {
          'email': email,
          'username': email.split('@')[0], // Generate username from email
          'password': password,
          'full_name': fullName,
        },
      );

      // After register, login automatically
      return await login(email, password);
    } catch (e) {
      if (e is DioException) {
        // Check if it's a validation error
        if (e.response?.statusCode == 422) {
          throw Exception('Dữ liệu không hợp lệ: ${e.response?.data}');
        }
        throw Exception(e.response?.data['detail'] ?? 'Đăng ký thất bại');
      }
      throw Exception('Đăng ký thất bại: ${e.toString()}');
    }
  }

  // Login with Google
  Future<User> loginWithGoogle() async {
    try {
      // 1. Trigger Google Sign-In flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn().catchError((e) {
        if (e is MissingPluginException) {
          throw Exception('Đăng nhập Google không được hỗ trợ trên nền tảng này');
        }
        throw e;
      });
      if (googleUser == null) {
        throw Exception('Người dùng đã huỷ đăng nhập');
      }

      // 2. Get authentication tokens from Google
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final String? idToken = googleAuth.idToken;

      if (idToken == null) {
        throw Exception('Không lấy được Google ID token');
      }

      // 3. Send ID token to backend to get app JWT
      final response = await _apiService.client.post(
        '/users/google-login',
        data: {'id_token': idToken},
      );

      final token = response.data['access_token'];
      await _saveToken(token);

      // 4. Fetch current user info
      return await _fetchCurrentUser();
    } catch (e) {
      if (e is DioException) {
        throw Exception(
            e.response?.data['detail'] ?? 'Đăng nhập Google thất bại');
      }
      rethrow;
    }
  }

  // Check if user is logged in
  bool isLoggedIn() {
    return _currentUser != null;
  }

  // Forgot password
  Future<void> forgotPassword(String email) async {
    try {
      await Future.delayed(const Duration(seconds: 1));
    } catch (e) {
      throw Exception('Gửci email khôi phục thất bại: ${e.toString()}');
    }
  }

  // Check if email exists
  Future<bool> checkEmailExists(String email) async {
    try {
      // TODO: Implement actual API call
      await Future.delayed(const Duration(milliseconds: 500));

      // Mock: some emails are already taken
      final takenEmails = ['test@example.com', 'admin@openagri.com'];
      return takenEmails.contains(email.toLowerCase());
    } catch (e) {
      return false;
    }
  }
}
