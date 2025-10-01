import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../models/auth_request.dart';

class AuthService {
  static const String _baseUrl = 'http://localhost:3000/api';
  static const String _tokenKey = 'auth_token';

  final Dio _dio = Dio();

  AuthService() {
    _dio.options.baseUrl = _baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 5);
    _dio.options.receiveTimeout = const Duration(seconds: 3);
    _dio.options.headers = {
      'Content-Type': 'application/json',
    };
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  Future<void> _removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  Future<void> _setAuthHeader() async {
    final token = await _getToken();
    if (token != null) {
      _dio.options.headers['Authorization'] = 'Bearer $token';
    } else {
      _dio.options.headers.remove('Authorization');
    }
  }

  Future<User> signIn(SignInRequest request) async {
    try {
      await _setAuthHeader();
      final response = await _dio.post('/auth/signin', data: request.toJson());
      
      if (response.statusCode == 200) {
        final data = response.data;
        final user = User.fromJson(data['user']);
        await _saveToken(data['token']);
        return user;
      } else {
        throw Exception('Sign in failed');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw Exception('Invalid email or password');
      } else if (e.response?.statusCode == 404) {
        throw Exception('User not found');
      } else {
        throw Exception('Network error. Please try again.');
      }
    } catch (e) {
      throw Exception('An unexpected error occurred');
    }
  }

  Future<User> signUp(SignUpRequest request) async {
    try {
      await _setAuthHeader();
      final response = await _dio.post('/auth/signup', data: request.toJson());
      
      if (response.statusCode == 201) {
        final data = response.data;
        final user = User.fromJson(data['user']);
        await _saveToken(data['token']);
        return user;
      } else {
        throw Exception('Sign up failed');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 409) {
        throw Exception('Email already exists');
      } else if (e.response?.statusCode == 400) {
        throw Exception('Invalid request data');
      } else {
        throw Exception('Network error. Please try again.');
      }
    } catch (e) {
      throw Exception('An unexpected error occurred');
    }
  }

  Future<User?> getCurrentUser() async {
    try {
      await _setAuthHeader();
      final response = await _dio.get('/auth/me');
      
      if (response.statusCode == 200) {
        return User.fromJson(response.data['user']);
      }
      return null;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await _removeToken();
        return null;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<void> signOut() async {
    try {
      await _setAuthHeader();
      await _dio.post('/auth/signout');
    } catch (e) {
      // Even if the server request fails, we should still clear local storage
    } finally {
      await _removeToken();
    }
  }

  Future<bool> isAuthenticated() async {
    final token = await _getToken();
    if (token == null) return false;
    
    final user = await getCurrentUser();
    return user != null;
  }
}
