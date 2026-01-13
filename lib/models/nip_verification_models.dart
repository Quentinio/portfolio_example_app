// Models for NIP (Polish Tax Identification Number) verification
// 
// These models represent the data structures used in business verification,
// similar to KYC (Know Your Customer) processes in banking software.

class NipValidationResult {
  final bool success;
  final bool isValid;
  final String nip;
  final String? cleanNip;
  final String? formattedNip;
  final String? error;
  final String? code;

  NipValidationResult({
    required this.success,
    required this.isValid,
    required this.nip,
    this.cleanNip,
    this.formattedNip,
    this.error,
    this.code,
  });

  factory NipValidationResult.fromApi(Map<String, dynamic> json) {
    return NipValidationResult(
      success: json['success'] ?? false,
      isValid: json['isValid'] ?? false,
      nip: json['nip'] ?? '',
      cleanNip: json['cleanNIP'],
      formattedNip: json['formattedNIP'],
      error: json['error'],
      code: json['code'],
    );
  }
}

/// Result of full NIP verification
class NipVerificationResult {
  final bool success;
  final bool isValid;
  final String nip;
  final String? formattedNip;
  final CompanyInfo? company;
  final String? source;
  final String? warning;
  final String? error;
  final String? code;

  NipVerificationResult({
    required this.success,
    required this.isValid,
    required this.nip,
    this.formattedNip,
    this.company,
    this.source,
    this.warning,
    this.error,
    this.code,
  });

  factory NipVerificationResult.fromApi(Map<String, dynamic> json) {
    return NipVerificationResult(
      success: json['success'] ?? false,
      isValid: json['isValid'] ?? false,
      nip: json['nip'] ?? '',
      formattedNip: json['formattedNIP'],
      company: json['company'] != null 
          ? CompanyInfo.fromApi(json['company'] as Map<String, dynamic>) 
          : null,
      source: json['source'],
      warning: json['warning'],
      error: json['error'],
      code: json['code'],
    );
  }
}

/// Company information from NIP verification
/// 
/// This represents verified business entity information,
/// similar to business account verification in banking systems.
class CompanyInfo {
  final String name;
  final String address;
  final String status;
  final DateTime verifiedAt;

  CompanyInfo({
    required this.name,
    required this.address,
    required this.status,
    required this.verifiedAt,
  });

  factory CompanyInfo.fromApi(Map<String, dynamic> json) {
    // Handle nested address structure
    String addressString = '';
    if (json['address'] != null) {
      if (json['address'] is String) {
        addressString = json['address'] as String;
      } else if (json['address'] is Map<String, dynamic>) {
        final addressMap = json['address'] as Map<String, dynamic>;
        final parts = <String>[];
        
        if (addressMap['street'] != null) parts.add(addressMap['street']);
        if (addressMap['buildingNumber'] != null) {
          parts.add(addressMap['buildingNumber']);
        }
        if (addressMap['flatNumber'] != null) {
          parts.add('m. ${addressMap['flatNumber']}');
        }
        if (addressMap['postalCode'] != null && addressMap['city'] != null) {
          parts.add('${addressMap['postalCode']} ${addressMap['city']}');
        }
        
        addressString = parts.join(' ');
      }
    }

    final status = json['status'] ?? 'Aktywny';
    
    return CompanyInfo(
      name: json['name'] ?? '',
      address: addressString,
      status: status,
      verifiedAt: DateTime.parse(json['verifiedAt'] as String),
    );
  }
}
