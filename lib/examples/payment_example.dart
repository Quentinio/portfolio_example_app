import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/payment/payment_bloc.dart';
import '../bloc/payment/payment_event.dart' as payment_event;
import '../bloc/payment/payment_state.dart' as payment_state;
import '../services/payment_service.dart';
import '../l10n/app_localizations.dart';


class PaymentExample extends StatelessWidget {
  const PaymentExample({super.key});

  @override
  Widget build(BuildContext context) {
    final paymentService = PaymentService(backendBaseUrl: 'https://api.example.com');

    return BlocProvider(
      create: (context) => PaymentBloc(paymentService: paymentService),
      child: const _PaymentView(),
    );
  }
}

class _PaymentView extends StatelessWidget {
  const _PaymentView();

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.paymentTitle),
      ),
      body: BlocConsumer<PaymentBloc, payment_state.PaymentState>(
        listener: (context, state) {
          if (state is payment_state.PaymentSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(localizations.paymentSuccess),
                backgroundColor: Colors.green,
              ),
            );
          } else if (state is payment_state.PaymentFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(localizations.paymentError(state.error)),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Payment amount input
                TextField(
                  decoration: InputDecoration(
                    labelText: localizations.paymentAmount,
                    hintText: '5000',
                  ),
                  keyboardType: TextInputType.number,
                  enabled: state is payment_state.PaymentInitial || state is payment_state.PaymentFailure,
                ),
                const SizedBox(height: 16),

                _buildStateDisplay(context, state, localizations),

                const SizedBox(height: 24),

                if (state is payment_state.PaymentInitial || state is payment_state.PaymentFailure)
                  ElevatedButton(
                    onPressed: () {
                      context.read<PaymentBloc>().add(
                            const payment_event.PaymentInitiated(
                              amount: 5000,
                              currency: 'pln',
                            ),
                          );
                    },
                    child: Text(localizations.confirm),
                  ),

                if (state is payment_state.PaymentSuccess)
                  ElevatedButton(
                    onPressed: () {
                      context.read<PaymentBloc>().add(const payment_event.PaymentReset());
                    },
                    child: Text(localizations.retry),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStateDisplay(
    BuildContext context,
    payment_state.PaymentState state,
    AppLocalizations localizations,
  ) {
    if (state is payment_state.PaymentInitial) {
      return Text(
        localizations.loading,
        style: Theme.of(context).textTheme.bodyLarge,
      );
    } else if (state is payment_state.PaymentIntentCreating) {
      return Column(
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 8),
          Text(localizations.paymentProcessing),
        ],
      );
    } else if (state is payment_state.PaymentProcessing) {
      return Column(
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 8),
          Text(localizations.paymentProcessing),
          const SizedBox(height: 8),
          Text(
            localizations.formatCurrency(state.amount, state.currency),
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ],
      );
    } else if (state is payment_state.PaymentSuccess) {
      return Column(
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 48),
          const SizedBox(height: 8),
          Text(
            localizations.paymentSuccess,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            localizations.formatCurrency(state.amount, state.currency),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      );
    } else if (state is payment_state.PaymentFailure) {
      return Column(
        children: [
          const Icon(Icons.error, color: Colors.red, size: 48),
          const SizedBox(height: 8),
          Text(
            localizations.paymentFailed,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            localizations.paymentError(state.error),
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      );
    }

    return const SizedBox.shrink();
  }
}
