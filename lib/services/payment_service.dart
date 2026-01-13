import 'dart:convert';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;

/// Payment Service for Stripe Integration
/// 
/// Banking Software Features Demonstrated:
/// - Secure payment intent creation
/// - Payment sheet integration
/// - Error handling for payment failures
/// - Currency support
/// - Metadata tracking for transactions
class PaymentService {
  final String backendBaseUrl;
  static const String _merchantName = 'Banking App';

  PaymentService({required this.backendBaseUrl});

  /// Create PaymentIntent on backend and return clientSecret
  /// 
  /// This demonstrates the secure payment flow:
  /// 1. Client requests payment intent from backend
  /// 2. Backend creates secure payment intent with Stripe
  /// 3. Client receives client secret (not full payment details)
  /// 4. Client uses secret to initialize payment sheet
  Future<String> createPaymentIntent({
    required int amount,
    String currency = 'pln',
    Map<String, String>? metadata,
  }) async {
    final url = Uri.parse('$backendBaseUrl/payment/create-payment-intent');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'amount': amount,
        'currency': currency,
        'metadata': metadata ?? {},
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to create payment intent: ${response.body}');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final clientSecret = data['clientSecret'] as String?;
    if (clientSecret == null) {
      throw Exception('PaymentIntent clientSecret missing');
    }
    return clientSecret;
  }

  /// Initialize and present Stripe Payment Sheet
  /// 
  /// This is the main payment method that:
  /// 1. Creates a secure payment intent
  /// 2. Initializes Stripe payment sheet
  /// 3. Presents the payment UI to user
  /// 4. Handles payment completion or errors
  Future<void> pay({
    required int amount,
    String currency = 'pln',
    Map<String, String>? metadata,
  }) async {
    // Step 1: Create payment intent on backend
    final clientSecret = await createPaymentIntent(
      amount: amount,
      currency: currency,
      metadata: metadata,
    );

    // Step 2: Initialize Stripe payment sheet
    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        paymentIntentClientSecret: clientSecret,
        merchantDisplayName: _merchantName,
      ),
    );

    // Step 3: Present payment sheet to user
    try {
      await Stripe.instance.presentPaymentSheet();
      // Payment successful - backend webhook will handle confirmation
    } on StripeException catch (e) {
      // Handle Stripe-specific errors
      throw PaymentException(
        message: e.error.message ?? 'Payment failed',
        code: e.error.code.toString(),
        type: e.error.type.toString(),
      );
    } catch (e) {
      throw PaymentException(
        message: 'Payment error: $e',
        code: 'UNKNOWN_ERROR',
      );
    }
  }
}

/// Custom exception for payment errors
class PaymentException implements Exception {
  final String message;
  final String? code;
  final String? type;

  PaymentException({
    required this.message,
    this.code,
    this.type,
  });

  @override
  String toString() => 'PaymentException(message=$message, code=$code, type=$type)';
}
