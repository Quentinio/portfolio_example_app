import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// App Localizations for Banking Software
/// 
/// Banking Software Features Demonstrated:
/// - Internationalization (i18n)
/// - Multi-language support
/// - Localized error messages
/// - Currency formatting
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  // ==================== Payment ====================

  String get paymentTitle => _localizedValues[locale.languageCode]?['paymentTitle'] ?? 'Payment';
  String get paymentProcessing => _localizedValues[locale.languageCode]?['paymentProcessing'] ?? 'Processing payment...';
  String get paymentSuccess => _localizedValues[locale.languageCode]?['paymentSuccess'] ?? 'Payment successful';
  String get paymentFailed => _localizedValues[locale.languageCode]?['paymentFailed'] ?? 'Payment failed';
  String get paymentAmount => _localizedValues[locale.languageCode]?['paymentAmount'] ?? 'Amount';
  String get paymentCurrency => _localizedValues[locale.languageCode]?['paymentCurrency'] ?? 'Currency';

  String paymentError(String error) =>
      _localizedValues[locale.languageCode]?['paymentError']?.replaceAll('{error}', error) ??
      'Payment error: $error';

  // ==================== Verification ====================

  String get verificationTitle =>
      _localizedValues[locale.languageCode]?['verificationTitle'] ?? 'Business Verification';
  String get verificationProcessing =>
      _localizedValues[locale.languageCode]?['verificationProcessing'] ?? 'Verifying...';
  String get verificationSuccess =>
      _localizedValues[locale.languageCode]?['verificationSuccess'] ?? 'Verification successful';
  String get verificationFailed =>
      _localizedValues[locale.languageCode]?['verificationFailed'] ?? 'Verification failed';
  String get nipNumber => _localizedValues[locale.languageCode]?['nipNumber'] ?? 'NIP Number';
  String get companyName => _localizedValues[locale.languageCode]?['companyName'] ?? 'Company Name';
  String get companyAddress =>
      _localizedValues[locale.languageCode]?['companyAddress'] ?? 'Company Address';
  String get companyStatus =>
      _localizedValues[locale.languageCode]?['companyStatus'] ?? 'Status';

  // ==================== Balance ====================

  String get balanceTitle =>
      _localizedValues[locale.languageCode]?['balanceTitle'] ?? 'Balance';
  String get currentBalance =>
      _localizedValues[locale.languageCode]?['currentBalance'] ?? 'Current Balance';
  String get transactionHistory =>
      _localizedValues[locale.languageCode]?['transactionHistory'] ?? 'Transaction History';
  String get insufficientBalance =>
      _localizedValues[locale.languageCode]?['insufficientBalance'] ?? 'Insufficient balance';

  // ==================== Errors ====================

  String get errorNetwork =>
      _localizedValues[locale.languageCode]?['errorNetwork'] ?? 'Network error';
  String get errorTimeout =>
      _localizedValues[locale.languageCode]?['errorTimeout'] ?? 'Request timeout';
  String get errorUnknown =>
      _localizedValues[locale.languageCode]?['errorUnknown'] ?? 'Unknown error';

  // ==================== Common ====================

  String get loading => _localizedValues[locale.languageCode]?['loading'] ?? 'Loading...';
  String get retry => _localizedValues[locale.languageCode]?['retry'] ?? 'Retry';
  String get cancel => _localizedValues[locale.languageCode]?['cancel'] ?? 'Cancel';
  String get confirm => _localizedValues[locale.languageCode]?['confirm'] ?? 'Confirm';
  String get success => _localizedValues[locale.languageCode]?['success'] ?? 'Success';
  String get error => _localizedValues[locale.languageCode]?['error'] ?? 'Error';

  // ==================== Formatting ====================

  String formatCurrency(int amountInCents, String currency) {
    final formatter = NumberFormat.currency(
      symbol: _getCurrencySymbol(currency),
      decimalDigits: 2,
    );
    return formatter.format(amountInCents / 100);
  }

  String formatDate(DateTime date) {
    return DateFormat.yMMMd(locale.languageCode).format(date);
  }

  String formatDateTime(DateTime date) {
    return DateFormat.yMMMd(locale.languageCode).add_Hm().format(date);
  }

  String _getCurrencySymbol(String currency) {
    switch (currency.toUpperCase()) {
      case 'PLN':
        return 'zł';
      case 'USD':
        return '\$';
      case 'EUR':
        return '€';
      case 'GBP':
        return '£';
      default:
        return currency;
    }
  }

  // ==================== Localized Values ====================

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'paymentTitle': 'Payment',
      'paymentProcessing': 'Processing payment...',
      'paymentSuccess': 'Payment successful',
      'paymentFailed': 'Payment failed',
      'paymentAmount': 'Amount',
      'paymentCurrency': 'Currency',
      'paymentError': 'Payment error: {error}',
      'verificationTitle': 'Business Verification',
      'verificationProcessing': 'Verifying...',
      'verificationSuccess': 'Verification successful',
      'verificationFailed': 'Verification failed',
      'nipNumber': 'NIP Number',
      'companyName': 'Company Name',
      'companyAddress': 'Company Address',
      'companyStatus': 'Status',
      'balanceTitle': 'Balance',
      'currentBalance': 'Current Balance',
      'transactionHistory': 'Transaction History',
      'insufficientBalance': 'Insufficient balance',
      'errorNetwork': 'Network error',
      'errorTimeout': 'Request timeout',
      'errorUnknown': 'Unknown error',
      'loading': 'Loading...',
      'retry': 'Retry',
      'cancel': 'Cancel',
      'confirm': 'Confirm',
      'success': 'Success',
      'error': 'Error',
    },
    'pl': {
      'paymentTitle': 'Płatność',
      'paymentProcessing': 'Przetwarzanie płatności...',
      'paymentSuccess': 'Płatność zakończona sukcesem',
      'paymentFailed': 'Płatność nie powiodła się',
      'paymentAmount': 'Kwota',
      'paymentCurrency': 'Waluta',
      'paymentError': 'Błąd płatności: {error}',
      'verificationTitle': 'Weryfikacja firmy',
      'verificationProcessing': 'Weryfikowanie...',
      'verificationSuccess': 'Weryfikacja zakończona sukcesem',
      'verificationFailed': 'Weryfikacja nie powiodła się',
      'nipNumber': 'Numer NIP',
      'companyName': 'Nazwa firmy',
      'companyAddress': 'Adres firmy',
      'companyStatus': 'Status',
      'balanceTitle': 'Saldo',
      'currentBalance': 'Aktualne saldo',
      'transactionHistory': 'Historia transakcji',
      'insufficientBalance': 'Niewystarczające saldo',
      'errorNetwork': 'Błąd sieci',
      'errorTimeout': 'Przekroczono limit czasu',
      'errorUnknown': 'Nieznany błąd',
      'loading': 'Ładowanie...',
      'retry': 'Ponów',
      'cancel': 'Anuluj',
      'confirm': 'Potwierdź',
      'success': 'Sukces',
      'error': 'Błąd',
    },
  };
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'pl'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
