import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class AuthResult {
  final bool success;
  final String message;
  final String? token;

  const AuthResult({
    required this.success,
    required this.message,
    this.token,
  });
}

class ApiService {
  static const String _factUrl = 'https://catfact.ninja/fact';
  static const String _authBaseUrl =
      'http://restapi.adequateshop.com/api/authaccount';

  static const Map<String, String> _jsonHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  static Future<String?> getRandomFact() async {
    try {
      final response = await http
          .get(Uri.parse(_factUrl))
          .timeout(const Duration(seconds: 12));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final fact = data['fact']?.toString().trim();
        if (fact == null || fact.isEmpty) {
          throw Exception('Dữ liệu fact rỗng từ máy chủ.');
        }
        return fact;
      }

      throw Exception('Lỗi máy chủ (HTTP ${response.statusCode}).');
    } on SocketException {
      throw Exception('Không có kết nối mạng. Vui lòng kiểm tra Internet.');
    } on TimeoutException {
      throw Exception('Hết thời gian chờ phản hồi từ máy chủ.');
    } on FormatException {
      throw Exception('Lỗi định dạng JSON trả về.');
    }
  }

  static Future<AuthResult> registerAPI({
    required String name,
    required String email,
    required String password,
  }) async {
    final uri = Uri.parse('$_authBaseUrl/registration');
    final payload = jsonEncode({
      'name': name.trim(),
      'email': email.trim(),
      'password': password,
    });

    return _postAuth(uri: uri, payload: payload, actionLabel: 'Đăng ký');
  }

  static Future<AuthResult> loginAPI({
    required String email,
    required String password,
  }) async {
    final uri = Uri.parse('$_authBaseUrl/login');
    final payload = jsonEncode({
      'email': email.trim(),
      'password': password,
    });

    return _postAuth(uri: uri, payload: payload, actionLabel: 'Đăng nhập');
  }

  static Future<AuthResult> _postAuth({
    required Uri uri,
    required String payload,
    required String actionLabel,
  }) async {
    try {
      final response = await http
          .post(uri, headers: _jsonHeaders, body: payload)
          .timeout(const Duration(seconds: 15));

      Map<String, dynamic> bodyMap = {};
      if (response.body.isNotEmpty) {
        final decoded = jsonDecode(response.body);
        if (decoded is Map<String, dynamic>) {
          bodyMap = decoded;
        }
      }

      final code = bodyMap['code'];
      final message = (bodyMap['message'] ?? '').toString().trim();
      final data = bodyMap['data'] is Map<String, dynamic>
          ? bodyMap['data'] as Map<String, dynamic>
          : null;
      final token = data?['Token']?.toString();

      final isOk = (response.statusCode == 200 || response.statusCode == 201) &&
          (code == null || code == 0 || code == 200 || code == 201 || token != null);

      if (isOk) {
        return AuthResult(
          success: true,
          message: message.isNotEmpty ? message : '$actionLabel thành công.',
          token: token,
        );
      }

      return AuthResult(
        success: false,
        message: message.isNotEmpty
            ? message
            : '$actionLabel thất bại (HTTP ${response.statusCode}).',
      );
    } on SocketException {
      return const AuthResult(
        success: false,
        message: 'Không thể kết nối mạng. Kiểm tra lại Internet.',
      );
    } on TimeoutException {
      return const AuthResult(
        success: false,
        message: 'Máy chủ phản hồi quá lâu (timeout).',
      );
    } on FormatException {
      return const AuthResult(
        success: false,
        message: 'Phản hồi từ máy chủ không đúng định dạng JSON.',
      );
    } catch (e) {
      return AuthResult(
        success: false,
        message: 'Đã xảy ra lỗi: $e',
      );
    }
  }
}