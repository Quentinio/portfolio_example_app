/// Security Utilities
/// 
/// Banking Software Features Demonstrated:
/// - Data masking for sensitive information
/// - Token validation
/// - Secure data handling
/// - Privacy protection
class SecurityUtils {
  /// Mask sensitive data (e.g., credit card numbers, account numbers)
  /// 
  /// Example: "1234567890" -> "1234****7890"
  /// 
  /// Used to protect sensitive data in logs and UI
  static String maskSensitiveData(String data, {int visibleChars = 4}) {
    if (data.length <= visibleChars * 2) {
      return '*' * data.length;
    }
    final start = data.substring(0, visibleChars);
    final end = data.substring(data.length - visibleChars);
    final middle = '*' * (data.length - visibleChars * 2);
    return '$start$middle$end';
  }

  /// Mask email address (show only first and last characters)
  /// 
  /// Example: "user@example.com" -> "u***@example.com"
  static String maskEmail(String email) {
    final parts = email.split('@');
    if (parts.length != 2) return email;
    
    final username = parts[0];
    final domain = parts[1];
    
    if (username.length <= 1) {
      return '$username@$domain';
    }
    
    final maskedUsername = '${username[0]}${'*' * (username.length - 1)}';
    return '$maskedUsername@$domain';
  }

  /// Mask phone number
  /// 
  /// Example: "+48123456789" -> "+48***6789"
  static String maskPhoneNumber(String phone) {
    if (phone.length <= 6) {
      return '*' * phone.length;
    }
    final start = phone.substring(0, 3);
    final end = phone.substring(phone.length - 4);
    final middle = '*' * (phone.length - 7);
    return '$start$middle$end';
  }

  /// Validate token format (basic check)
  /// 
  /// Tokens should be alphanumeric and of reasonable length
  static bool isValidTokenFormat(String token) {
    return token.length >= 20 && 
           RegExp(r'^[A-Za-z0-9\-_]+$').hasMatch(token);
  }

  /// Validate API key format
  static bool isValidApiKeyFormat(String apiKey) {
    return apiKey.length >= 16 && 
           RegExp(r'^[A-Za-z0-9\-_]+$').hasMatch(apiKey);
  }

  /// Check if string contains sensitive patterns
  /// 
  /// Used to detect accidentally logged sensitive data
  static bool containsSensitivePattern(String text) {
    final patterns = [
      RegExp(r'\b\d{4}[\s-]?\d{4}[\s-]?\d{4}[\s-]?\d{4}\b'), // Credit card
      RegExp(r'\b\d{3}-\d{3}-\d{2}-\d{2}\b'), // NIP
      RegExp(r'\b[A-Z]{2}\d{2}[A-Z0-9]{4,30}\b'), // IBAN
      RegExp(r'Bearer\s+[A-Za-z0-9\-_]{20,}'), // Bearer token
    ];
    
    return patterns.any((pattern) => pattern.hasMatch(text));
  }

  /// Sanitize string for logging (remove sensitive data)
  static String sanitizeForLogging(String text) {
    String sanitized = text;
    
    // Mask potential credit card numbers
    sanitized = sanitized.replaceAllMapped(
      RegExp(r'\b\d{4}[\s-]?\d{4}[\s-]?\d{4}[\s-]?\d{4}\b'),
      (match) => maskSensitiveData(match.group(0) ?? '', visibleChars: 4),
    );
    
    // Mask potential tokens
    sanitized = sanitized.replaceAllMapped(
      RegExp(r'Bearer\s+([A-Za-z0-9\-_]{20,})'),
      (match) => 'Bearer ${maskSensitiveData(match.group(1) ?? '', visibleChars: 4)}',
    );
    
    return sanitized;
  }

  /// Generate a secure random string (for testing/demo purposes)
  /// 
  /// Note: For production, use proper cryptographic random generators
  static String generateRandomString(int length) {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    final random = DateTime.now().millisecondsSinceEpoch;
    final buffer = StringBuffer();
    
    for (int i = 0; i < length; i++) {
      buffer.write(chars[(random + i) % chars.length]);
    }
    
    return buffer.toString();
  }
}
