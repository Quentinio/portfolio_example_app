/// Currency and Amount Utilities
/// 
/// Banking Software Features Demonstrated:
/// - Currency formatting for display
/// - Amount validation
/// - Conversion between display and storage formats
/// - Financial calculations
class CurrencyUtils {
  /// Format amount in smallest currency unit (cents) to display format
  /// 
  /// Example: 5000 cents -> "50.00 PLN"
  static String formatAmount(int amountInCents, {String currency = 'PLN'}) {
    final amount = amountInCents / 100;
    return '${amount.toStringAsFixed(2)} $currency';
  }

  /// Format amount with thousand separators
  /// 
  /// Example: 50000 -> "500.00 PLN"
  static String formatAmountWithSeparators(
    int amountInCents, {
    String currency = 'PLN',
    String separator = ' ',
  }) {
    final amount = amountInCents / 100;
    final parts = amount.toStringAsFixed(2).split('.');
    final integerPart = parts[0];
    final decimalPart = parts[1];

    // Add thousand separators
    String formattedInteger = '';
    for (int i = integerPart.length - 1, j = 0; i >= 0; i--, j++) {
      if (j > 0 && j % 3 == 0) {
        formattedInteger = separator + formattedInteger;
      }
      formattedInteger = integerPart[i] + formattedInteger;
    }

    return '$formattedInteger.$decimalPart $currency';
  }

  /// Validate amount is positive and within limits
  /// 
  /// Used for transaction validation in banking software
  static bool isValidAmount(int amount, {int? min, int? max}) {
    if (amount <= 0) return false;
    if (min != null && amount < min) return false;
    if (max != null && amount > max) return false;
    return true;
  }

  /// Convert display amount to smallest currency unit (cents)
  /// 
  /// Example: 50.00 -> 5000 cents
  static int toCents(double amount) {
    return (amount * 100).round();
  }

  /// Calculate percentage of amount
  /// 
  /// Useful for fees, taxes, discounts
  static int calculatePercentage(int amount, double percentage) {
    return ((amount * percentage) / 100).round();
  }

  /// Add two amounts (in cents)
  static int addAmounts(int amount1, int amount2) {
    return amount1 + amount2;
  }

  /// Subtract two amounts (in cents)
  /// Returns null if result would be negative
  static int? subtractAmounts(int amount1, int amount2) {
    final result = amount1 - amount2;
    return result >= 0 ? result : null;
  }
}
