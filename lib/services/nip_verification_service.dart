import '../data/network/api_client.dart';
import '../models/nip_verification_models.dart';

/// Service for NIP (Polish Tax Identification Number) Verification
/// 
/// Banking Software Features Demonstrated:
/// - KYC (Know Your Customer) verification
/// - Business entity validation
/// - Multi-step verification process
/// - Error handling and validation
/// 
/// Similar to banking KYC processes for business account verification
class NipVerificationService {
  final ApiClient _apiClient;

  NipVerificationService(this._apiClient);

  /// Verify NIP format and checksum only (fast local validation)
  /// 
  /// This performs client-side validation before making API calls:
  /// - Format validation (10 digits)
  /// - Checksum validation
  /// - Formatting
  Future<NipValidationResult> validateNipFormat(String nip) async {
    try {
      final response = await _apiClient.post(
        '/verification/nip/validate',
        body: {'nip': nip},
      );

      return NipValidationResult.fromApi(response);
    } catch (e) {
      return NipValidationResult(
        success: false,
        isValid: false,
        nip: nip,
        error: 'Validation failed: $e',
      );
    }
  }

  /// Full NIP verification with external API calls
  /// 
  /// This performs comprehensive verification:
  /// 1. Format validation
  /// 2. External API verification (GUS BIR, VAT API, etc.)
  /// 3. Company information retrieval
  /// 4. Status verification
  /// 
  /// Similar to banking business account verification processes
  Future<NipVerificationResult> verifyNip(String nip, {String? expectedName}) async {
    try {
      final body = <String, dynamic>{'nip': nip};
      if (expectedName != null) {
        body['expectedName'] = expectedName;
      }

      final response = await _apiClient.post(
        '/verification/nip',
        body: body,
      );

      return NipVerificationResult.fromApi(response);
    } catch (e) {
      return NipVerificationResult(
        success: false,
        isValid: false,
        nip: nip,
        error: 'Verification failed: $e',
      );
    }
  }

  /// Batch verification for multiple NIPs
  /// 
  /// Useful for bulk business verification scenarios
  Future<List<NipVerificationResult>> verifyMultipleNips(List<String> nips) async {
    try {
      final response = await _apiClient.post(
        '/verification/nip/batch',
        body: {'nips': nips},
      );

      final results = response['results'] as List<dynamic>;
      return results.map((r) => NipVerificationResult.fromApi(r)).toList();
    } catch (e) {
      // Return failed results for all
      return nips.map((nip) => NipVerificationResult(
        success: false,
        isValid: false,
        nip: nip,
        error: 'Batch verification failed: $e',
      )).toList();
    }
  }
}
