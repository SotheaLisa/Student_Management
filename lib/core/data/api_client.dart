import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiException implements Exception {
  ApiException(this.message);
  final String message;

  @override
  String toString() => message;
}

/// Talks to the Laravel backend. Change [baseUrl] if the server address changes:
///   Windows / Chrome:  http://127.0.0.1:8000/api
///   Android emulator:  http://10.0.2.2:8000/api
///   Real phone:        http://YOUR_PC_IP:8000/api
class ApiClient {
  static const baseUrl = 'http://127.0.0.1:8000/api';

  static Future<List<Map<String, dynamic>>> getList(String path) async {
    final data = await _send('GET', path);
    return (data as List).cast<Map<String, dynamic>>();
  }

  static Future<void> post(String path, Map<String, dynamic> body) => _send('POST', path, body);

  static Future<void> put(String path, Map<String, dynamic> body) => _send('PUT', path, body);

  static Future<void> delete(String path) => _send('DELETE', path);

  static Future<dynamic> _send(String method, String path, [Map<String, dynamic>? body]) async {
    try {
      final request = http.Request(method, Uri.parse('$baseUrl$path'))
        ..headers.addAll({'Accept': 'application/json', 'Content-Type': 'application/json'});
      if (body != null) request.body = jsonEncode(body);

      final response = await http.Response.fromStream(
        await request.send().timeout(const Duration(seconds: 10)),
      );
      final decoded = response.body.trim().isEmpty ? null : jsonDecode(response.body);

      if (response.statusCode >= 400) throw ApiException(_errorMessage(decoded, response.statusCode));

      // Laravel resources wrap the result in {"data": ...}.
      return decoded is Map && decoded.containsKey('data') ? decoded['data'] : decoded;
    } on ApiException {
      rethrow;
    } catch (_) {
      throw ApiException('Cannot reach the server. Is "php artisan serve" running?');
    }
  }

  static String _errorMessage(dynamic body, int status) {
    if (body is Map) {
      final errors = body['errors'];
      if (errors is Map && errors.isNotEmpty) {
        final first = errors.values.first;
        return first is List && first.isNotEmpty ? '${first.first}' : '$first';
      }
      if (body['message'] is String) return body['message'] as String;
    }
    return 'Request failed ($status).';
  }
}
