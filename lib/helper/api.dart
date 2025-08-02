import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class Api {
  final Duration timeoutDuration = const Duration(seconds: 20);

  Map<String, String> _buildHeaders({String? token}) {
    final headers = {
      'Content-Type': 'application/json',
    };
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  void _logRequest({
    required String method,
    required String url,
    Map<String, String>? headers,
    dynamic body,
  }) {
    if (kDebugMode) {
      print('📤 [$method] Request to: $url');
      if (headers != null) print('📦 Headers: $headers');
      if (body != null) print('📝 Body: $body');
    }
  }

  void _logResponse(http.Response response) {
    if (kDebugMode) {
      print('📥 Response (${response.statusCode}): ${response.body}');
    }
  }

  dynamic _handleResponse(http.Response response) {
    _logResponse(response);
    final statusCode = response.statusCode;
    if (statusCode >= 200 && statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
          'HTTP error: $statusCode - ${response.reasonPhrase ?? 'Unknown error'}');
    }
  }

  Future<dynamic> get({required String url, String? token}) async {
    try {
      _logRequest(
          method: 'GET', url: url, headers: _buildHeaders(token: token));
      final response = await http
          .get(Uri.parse(url), headers: _buildHeaders(token: token))
          .timeout(timeoutDuration);

      return _handleResponse(response);
    } catch (e) {
      throw Exception('GET error: $e');
    }
  }

  Future<dynamic> post({
    required String url,
    required dynamic body,
    String? token,
  }) async {
    try {
      final encodedBody = jsonEncode(body);
      _logRequest(
          method: 'POST',
          url: url,
          headers: _buildHeaders(token: token),
          body: encodedBody);

      final response = await http
          .post(
            Uri.parse(url),
            headers: _buildHeaders(token: token),
            body: encodedBody,
          )
          .timeout(timeoutDuration);

      return _handleResponse(response);
    } catch (e) {
      throw Exception('POST error: $e');
    }
  }

  Future<dynamic> put({
    required String url,
    required dynamic body,
    String? token,
  }) async {
    try {
      final encodedBody = jsonEncode(body);
      _logRequest(
          method: 'PUT',
          url: url,
          headers: _buildHeaders(token: token),
          body: encodedBody);

      final response = await http
          .put(
            Uri.parse(url),
            headers: _buildHeaders(token: token),
            body: encodedBody,
          )
          .timeout(timeoutDuration);

      return _handleResponse(response);
    } catch (e) {
      throw Exception('PUT error: $e');
    }
  }

  Future<dynamic> delete({
    required String url,
    String? token,
  }) async {
    try {
      _logRequest(
          method: 'DELETE', url: url, headers: _buildHeaders(token: token));

      final response = await http
          .delete(
            Uri.parse(url),
            headers: _buildHeaders(token: token),
          )
          .timeout(timeoutDuration);

      return _handleResponse(response);
    } catch (e) {
      throw Exception('DELETE error: $e');
    }
  }
}
