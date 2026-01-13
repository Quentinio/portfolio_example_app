import 'package:equatable/equatable.dart';


abstract class PaymentState extends Equatable {
  const PaymentState();

  @override
  List<Object?> get props => [];
}

class PaymentInitial extends PaymentState {
  const PaymentInitial();
}

class PaymentIntentCreating extends PaymentState {
  final int amount;
  final String currency;

  const PaymentIntentCreating({
    required this.amount,
    required this.currency,
  });

  @override
  List<Object?> get props => [amount, currency];
}

class PaymentIntentReady extends PaymentState {
  final String clientSecret;
  final int amount;
  final String currency;

  const PaymentIntentReady({
    required this.clientSecret,
    required this.amount,
    required this.currency,
  });

  @override
  List<Object?> get props => [clientSecret, amount, currency];
}

class PaymentProcessing extends PaymentState {
  final String clientSecret;
  final int amount;
  final String currency;

  const PaymentProcessing({
    required this.clientSecret,
    required this.amount,
    required this.currency,
  });

  @override
  List<Object?> get props => [clientSecret, amount, currency];
}

class PaymentSuccess extends PaymentState {
  final String paymentIntentId;
  final int amount;
  final String currency;
  final Map<String, dynamic>? metadata;

  const PaymentSuccess({
    required this.paymentIntentId,
    required this.amount,
    required this.currency,
    this.metadata,
  });

  @override
  List<Object?> get props => [paymentIntentId, amount, currency, metadata];
}

class PaymentFailure extends PaymentState {
  final String error;
  final String? code;
  final String? type;
  final int? amount;
  final String? currency;

  const PaymentFailure({
    required this.error,
    this.code,
    this.type,
    this.amount,
    this.currency,
  });

  @override
  List<Object?> get props => [error, code, type, amount, currency];
}
