import 'dart:convert';
import 'package:http/http.dart' as http;

/// Custom exception for API errors
/// Demonstrates proper error handling in banking software
class ApiException implements Exception {
  final String message;
  final String? error;
  final String? code; // e.g. MISSING_FIELDS, INVALID_TOKEN, etc
  final int? status;

  ApiException(this.message, {this.error, this.code, this.status});

  @override
  String toString() => 
      'ApiException(status=$status, code=$code, error=$error, message=$message)';

  static ApiException fromResponse(http.Response resp) {
    try {
      final Map<String, dynamic> data = jsonDecode(resp.body) as Map<String, dynamic>;
      return ApiException(
        (data['message'] ?? 'Unknown error').toString(),
        error: data['error']?.toString(),
        code: data['code']?.toString(),
        status: resp.statusCode,
      );
    } catch (_) {
      return ApiException(
        'HTTP ${resp.statusCode}: ${resp.reasonPhrase}', 
        status: resp.statusCode
      );
    }
  }
}
