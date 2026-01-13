import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../services/nip_verification_service.dart';
import '../data/network/api_client.dart';
import '../utils/validation_utils.dart';

/// Example widget demonstrating verification with localization
/// 
/// Banking Software Features Demonstrated:
/// - Business verification (KYC-like)
/// - Localized UI
/// - Input validation
/// - Error handling
class VerificationExample extends StatefulWidget {
  const VerificationExample({super.key});

  @override
  State<VerificationExample> createState() => _VerificationExampleState();
}

class _VerificationExampleState extends State<VerificationExample> {
  final _nipController = TextEditingController();
  final _companyNameController = TextEditingController();
  bool _isVerifying = false;
  String? _verificationResult;
  String? _error;

  @override
  void dispose() {
    _nipController.dispose();
    _companyNameController.dispose();
    super.dispose();
  }

  Future<void> _verifyNip() async {
    final nip = _nipController.text.trim();
    
    // Validate format
    if (!ValidationUtils.isValidNipFormat(nip)) {
      setState(() {
        _error = 'Invalid NIP format';
        _verificationResult = null;
      });
      return;
    }

    setState(() {
      _isVerifying = true;
      _error = null;
      _verificationResult = null;
    });

    try {
      final apiClient = ApiClient(
        baseUrl: 'https://api.example.com',
        apiKey: 'your-api-key',
      );
      
      final verificationService = NipVerificationService(apiClient);
      final result = await verificationService.verifyNip(
        nip,
        expectedName: _companyNameController.text.trim().isEmpty
            ? null
            : _companyNameController.text.trim(),
      );

      setState(() {
        _isVerifying = false;
        if (result.isValid && result.company != null) {
          _verificationResult = 'Company: ${result.company!.name}\n'
              'Address: ${result.company!.address}\n'
              'Status: ${result.company!.status}';
        } else {
          _error = result.error ?? 'Verification failed';
        }
      });
    } catch (e) {
      setState(() {
        _isVerifying = false;
        _error = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.verificationTitle),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // NIP input
            TextField(
              controller: _nipController,
              decoration: InputDecoration(
                labelText: localizations.nipNumber,
                hintText: '1234567890',
                border: const OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              enabled: !_isVerifying,
            ),
            const SizedBox(height: 16),

            // Company name input (optional)
            TextField(
              controller: _companyNameController,
              decoration: InputDecoration(
                labelText: localizations.companyName,
                hintText: 'Company Name (optional)',
                border: const OutlineInputBorder(),
              ),
              enabled: !_isVerifying,
            ),
            const SizedBox(height: 24),

            // Verify button
            ElevatedButton(
              onPressed: _isVerifying ? null : _verifyNip,
              child: _isVerifying
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        const SizedBox(width: 8),
                        Text(localizations.verificationProcessing),
                      ],
                    )
                  : Text(localizations.confirm),
            ),
            const SizedBox(height: 24),

            // Result display
            if (_verificationResult != null)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.check_circle, color: Colors.green),
                        const SizedBox(width: 8),
                        Text(
                          localizations.verificationSuccess,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Colors.green.shade900,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _verificationResult!,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),

            if (_error != null)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.error, color: Colors.red),
                        const SizedBox(width: 8),
                        Text(
                          localizations.verificationFailed,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Colors.red.shade900,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _error!,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
