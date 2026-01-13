import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'api_exception.dart';

/// Pure HTTP client for API requests
/// Handles authentication via Authorization Bearer token
/// 
/// Banking Software Features:
/// - Secure token-based authentication
/// - Request/response validation
/// - Error handling with proper exception types
/// - Timeout handling for reliability
class ApiClient {
  final String baseUrl;
  final String apiKey;
  final http.Client _client;
  String? _authToken;

  ApiClient({
    String? baseUrl,
    required this.apiKey,
    http.Client? client,
  }) : _client = client ?? http.Client(),
       baseUrl = _ensureProtocol(baseUrl ?? 'https://api.example.com') {
    if (kDebugMode) {
      print('🔧 ApiClient initialized with baseUrl: $baseUrl');
    }
  }

  /// Set the authorization token for all subsequent requests
  void setAuthToken(String? token) {
    _authToken = token;
  }

  /// Ensures the URL has a protocol, defaults to https if missing
  /// For localhost, defaults to http instead of https
  /// On Android emulator, replaces localhost with 10.0.2.2
  static String _ensureProtocol(String url) {
    String processedUrl = url;
    
    // On Android emulator, replace localhost with 10.0.2.2 to reach host machine
    if (!kIsWeb && Platform.isAndroid && processedUrl.contains('localhost')) {
      processedUrl = processedUrl.replaceAll('localhost', '10.0.2.2');
    }
    
    if (processedUrl.startsWith('http://') || processedUrl.startsWith('https://')) {
      return processedUrl;
    }
    
    // Check if it's a local IP address
    final isLocalAddress = processedUrl.contains('localhost') ||
        processedUrl.contains('127.0.0.1') ||
        processedUrl.contains('10.0.2.2') ||
        RegExp(r'\b(192\.168\.|10\.|172\.(1[6-9]|2[0-9]|3[01])\.)').hasMatch(processedUrl);
    
    // For local addresses, use http; otherwise default to https for security
    if (isLocalAddress) {
      return 'http://$processedUrl';
    }
    return 'https://$processedUrl';
  }

  Future<Map<String, String>> _baseHeaders() async {
    final headers = <String, String>{
      HttpHeaders.contentTypeHeader: 'application/json',
      'x-api-key': apiKey,
    };
    
    // Add Authorization header if token is available
    if (_authToken != null && _authToken!.isNotEmpty) {
      headers['Authorization'] = 'Bearer $_authToken';
    }
    
    return headers;
  }

  /// POST request with error handling
  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final normalizedPath = path.startsWith('/') ? path : '/$path';
    final fullUrl = baseUrl.endsWith('/') 
        ? '$baseUrl${normalizedPath.substring(1)}' 
        : '$baseUrl$normalizedPath';
    final headers = await _baseHeaders();
    
    if (kDebugMode) {
      print('🌐 API POST: $fullUrl');
    }
    
    final uri = Uri.parse(fullUrl);
    
    try {
      final resp = await _client.post(
        uri,
        headers: headers,
        body: jsonEncode(body ?? {}),
      ).timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw ApiException(
            'Request timeout - server took too long to respond',
            status: 408,
          );
        },
      );

      return _decodeOrThrow(resp);
    } on SocketException catch (e) {
      throw ApiException(
        'Network connection error: ${e.message}',
        status: 0,
        code: 'NETWORK_ERROR',
      );
    } on HttpException catch (e) {
      throw ApiException(
        'HTTP error: ${e.message}',
        status: 0,
        code: 'HTTP_ERROR',
      );
    } catch (e) {
      if (e is ApiException) {
        rethrow;
      }
      throw ApiException(
        'Connection error: $e',
        status: 0,
        code: 'CONNECTION_ERROR',
      );
    }
  }

  /// GET request
  Future<Map<String, dynamic>> get(String path) async {
    final fullUrl = '$baseUrl$path';
    final headers = await _baseHeaders();
    
    final uri = Uri.parse(fullUrl);
    final resp = await _client.get(
      uri,
      headers: headers,
    ).timeout(
      const Duration(seconds: 30),
      onTimeout: () {
        throw ApiException(
          'Request timeout - server took too long to respond',
          status: 408,
        );
      },
    );

    return _decodeOrThrow(resp);
  }

  /// Decode response or throw exception
  Map<String, dynamic> _decodeOrThrow(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      try {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } catch (e) {
        throw ApiException(
          'Invalid JSON response: $e',
          status: response.statusCode,
          code: 'INVALID_JSON',
        );
      }
    } else {
      // Try to parse error response
      Map<String, dynamic>? errorData;
      try {
        errorData = jsonDecode(response.body) as Map<String, dynamic>;
      } catch (e) {
        errorData = {'message': response.body};
      }

      final errorMessage = (errorData['message'] ?? errorData['error'] ?? 'Unknown error').toString();
      final errorCode = errorData['code']?.toString();
      
      throw ApiException(
        errorMessage,
        status: response.statusCode,
        code: errorCode,
        error: errorData['error']?.toString(),
      );
    }
  }

  void dispose() {
    _client.close();
  }
}
