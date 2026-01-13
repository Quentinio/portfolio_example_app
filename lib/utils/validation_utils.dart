
class ValidationUtils {
  /// Validate NIP format (10 digits)
  /// 
  /// NIP is Polish Tax Identification Number
  /// Used for business verification (KYC)
  static bool isValidNipFormat(String nip) {
    final cleanNip = nip.replaceAll(RegExp(r'\D'), '');
    return cleanNip.length == 10 && RegExp(r'^\d{10}$').hasMatch(cleanNip);
  }


  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }


  static bool isValidPhoneNumber(String phone) {
    final cleanPhone = phone.replaceAll(RegExp(r'\D'), '');
    return cleanPhone.length >= 9 && cleanPhone.length <= 15;
  }


  static bool isValidIbanFormat(String iban) {
    final cleanIban = iban.replaceAll(' ', '').toUpperCase();
    
    if (cleanIban.length < 15 || cleanIban.length > 34) {
      return false;
    }
    
    if (!RegExp(r'^[A-Z]{2}').hasMatch(cleanIban)) {
      return false;
    }
    

    return RegExp(r'^[A-Z]{2}[A-Z0-9]+$').hasMatch(cleanIban);
  }

 
  static bool isValidCardNumberFormat(String cardNumber) {
    final cleanCard = cardNumber.replaceAll(RegExp(r'\D'), '');
    return cleanCard.length >= 13 && cleanCard.length <= 19;
  }

  static bool isValidCvv(String cvv) {
    final cleanCvv = cvv.replaceAll(RegExp(r'\D'), '');
    return cleanCvv.length == 3 || cleanCvv.length == 4;
  }

  static bool isValidExpirationDate(String date) {
    final regex = RegExp(r'^(0[1-9]|1[0-2])\/([0-9]{2})$');
    if (!regex.hasMatch(date)) return false;
    
    final parts = date.split('/');
    final month = int.parse(parts[0]);
    final year = int.parse(parts[1]);
    final currentYear = DateTime.now().year % 100;
    final currentMonth = DateTime.now().month;
    
    if (year < currentYear) return false;
    if (year == currentYear && month < currentMonth) return false;
    
    return true;
  }

  static String sanitizeInput(String input) {
    return input
        .replaceAll(RegExp(r'<[^>]*>'), '') // Remove HTML tags
        .replaceAll(RegExp('[<>"\'\\\\]'), '') // Remove quotes and brackets
        .trim();
  }


  static bool isStrongPassword(String password) {
    if (password.length < 8) return false;
    if (!RegExp(r'[A-Z]').hasMatch(password)) return false;
    if (!RegExp(r'[a-z]').hasMatch(password)) return false;
    if (!RegExp(r'[0-9]').hasMatch(password)) return false;
    return true;
  }
}
