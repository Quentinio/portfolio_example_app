import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/payment_service.dart' show PaymentService, PaymentException;
import 'payment_event.dart' as events;
import 'payment_state.dart' as states;


class PaymentBloc extends Bloc<events.PaymentEvent, states.PaymentState> {
  final PaymentService _paymentService;

  PaymentBloc({required PaymentService paymentService})
      : _paymentService = paymentService,
        super(const states.PaymentInitial()) {
    on<events.PaymentInitiated>(_onPaymentInitiated);
    on<events.PaymentIntentCreated>(_onPaymentIntentCreated);
    on<events.PaymentProcessingEvent>(_onPaymentProcessing);
    on<events.PaymentSucceeded>(_onPaymentSucceeded);
    on<events.PaymentFailed>(_onPaymentFailed);
    on<events.PaymentReset>(_onPaymentReset);
  }

  Future<void> _onPaymentInitiated(
    events.PaymentInitiated event,
    Emitter<states.PaymentState> emit,
  ) async {
    emit(states.PaymentIntentCreating(
      amount: event.amount,
      currency: event.currency,
    ));

    try {
      final clientSecret = await _paymentService.createPaymentIntent(
        amount: event.amount,
        currency: event.currency,
        metadata: event.metadata,
      );

      emit(states.PaymentIntentReady(
        clientSecret: clientSecret,
        amount: event.amount,
        currency: event.currency,
      ));

      add(const events.PaymentProcessingEvent());
    } catch (e) {
      emit(states.PaymentFailure(
        error: e.toString(),
        amount: event.amount,
        currency: event.currency,
      ));
    }
  }

  void _onPaymentIntentCreated(
    events.PaymentIntentCreated event,
    Emitter<states.PaymentState> emit,
  ) {
    if (state is states.PaymentIntentCreating) {
      final currentState = state as states.PaymentIntentCreating;
      emit(states.PaymentIntentReady(
        clientSecret: event.clientSecret,
        amount: currentState.amount,
        currency: currentState.currency,
      ));
    }
  }

  Future<void> _onPaymentProcessing(
    events.PaymentProcessingEvent event,
    Emitter<states.PaymentState> emit,
  ) async {
    if (state is states.PaymentIntentReady) {
      final currentState = state as states.PaymentIntentReady;
      emit(states.PaymentProcessing(
        clientSecret: currentState.clientSecret,
        amount: currentState.amount,
        currency: currentState.currency,
      ));

      try {
        await _paymentService.pay(
          amount: currentState.amount,
          currency: currentState.currency,
        );


        add(events.PaymentSucceeded(
          paymentIntentId: 'pi_${DateTime.now().millisecondsSinceEpoch}',
          metadata: const {},
        ));
      } catch (e) {
        if (e is PaymentException) {
          add(events.PaymentFailed(
            error: e.message,
            code: e.code,
            type: e.type,
          ));
        } else {
          add(events.PaymentFailed(error: e.toString()));
        }
      }
    }
  }

  void _onPaymentSucceeded(
    events.PaymentSucceeded event,
    Emitter<states.PaymentState> emit,
  ) {
    if (state is states.PaymentProcessing) {
      final currentState = state as states.PaymentProcessing;
      emit(states.PaymentSuccess(
        paymentIntentId: event.paymentIntentId,
        amount: currentState.amount,
        currency: currentState.currency,
        metadata: event.metadata,
      ));
    }
  }

  void _onPaymentFailed(
    events.PaymentFailed event,
    Emitter<states.PaymentState> emit,
  ) {
    int? amount;
    String? currency;

    if (state is states.PaymentProcessing) {
      final currentState = state as states.PaymentProcessing;
      amount = currentState.amount;
      currency = currentState.currency;
    } else if (state is states.PaymentIntentReady) {
      final currentState = state as states.PaymentIntentReady;
      amount = currentState.amount;
      currency = currentState.currency;
    }

    emit(states.PaymentFailure(
      error: event.error,
      code: event.code,
      type: event.type,
      amount: amount,
      currency: currency,
    ));
  }


  void _onPaymentReset(
    events.PaymentReset event,
    Emitter<states.PaymentState> emit,
  ) {
    emit(const states.PaymentInitial());
  }
}
