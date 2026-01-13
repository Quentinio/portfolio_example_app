import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'examples/payment_example.dart';
import 'examples/verification_example.dart';

/// Main entry point for the portfolio demonstration
/// 
/// This demonstrates:
/// - Localization setup
/// - BLoC pattern integration
/// - Banking software features
void main() {
  runApp(const BankingPortfolioApp());
}

class BankingPortfolioApp extends StatelessWidget {
  const BankingPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Banking Software Portfolio',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      // Localization setup
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', ''), // English
        Locale('pl', ''), // Polish
      ],
      locale: const Locale('en'),
      home: const PortfolioHomePage(),
    );
  }
}

class PortfolioHomePage extends StatelessWidget {
  const PortfolioHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Banking Software Portfolio'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.account_balance, size: 64, color: Colors.blue),
            const SizedBox(height: 16),
            Text(
              'Banking Software Development Portfolio',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Flutter/Dart Code Examples',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFeatureItem('Payment Processing (Stripe)'),
                  _buildFeatureItem('Business Verification (KYC-like)'),
                  _buildFeatureItem('Secure Storage'),
                  _buildFeatureItem('API Client with Authentication'),
                  _buildFeatureItem('Balance/Transaction Management'),
                  _buildFeatureItem('BLoC State Management'),
                  _buildFeatureItem('Localization (i18n)'),
                ],
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PaymentExample(),
                  ),
                );
              },
              child: const Text('View Payment Example (BLoC + i18n)'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const VerificationExample(),
                  ),
                );
              },
              child: const Text('View Verification Example (i18n)'),
            ),
            const SizedBox(height: 16),
            Text(
              'See README.md for usage examples',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 20),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
