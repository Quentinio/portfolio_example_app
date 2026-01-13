import 'package:equatable/equatable.dart';


abstract class PaymentEvent extends Equatable {
  const PaymentEvent();

  @override
  List<Object?> get props => [];
}

class PaymentInitiated extends PaymentEvent {
  final int amount;
  final String currency;
  final Map<String, String>? metadata;

  const PaymentInitiated({
    required this.amount,
    this.currency = 'pln',
    this.metadata,
  });

  @override
  List<Object?> get props => [amount, currency, metadata];
}

class PaymentIntentCreated extends PaymentEvent {
  final String clientSecret;

  const PaymentIntentCreated(this.clientSecret);

  @override
  List<Object?> get props => [clientSecret];
}

class PaymentProcessingEvent extends PaymentEvent {
  const PaymentProcessingEvent();
}

class PaymentSucceeded extends PaymentEvent {
  final String paymentIntentId;
  final Map<String, dynamic>? metadata;

  const PaymentSucceeded({
    required this.paymentIntentId,
    this.metadata,
  });

  @override
  List<Object?> get props => [paymentIntentId, metadata];
}

class PaymentFailed extends PaymentEvent {
  final String error;
  final String? code;
  final String? type;

  const PaymentFailed({
    required this.error,
    this.code,
    this.type,
  });

  @override
  List<Object?> get props => [error, code, type];
}

class PaymentReset extends PaymentEvent {
  const PaymentReset();
}
