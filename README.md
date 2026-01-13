# Banking Software Development Portfolio - Flutter/Dart

This portfolio demonstrates key banking software development skills using Flutter and Dart, extracted from a production application.

## 🏦 Banking Software Features Demonstrated

### 1. Payment Processing
**File:** `lib/services/payment_service.dart`

- **Stripe Integration**: Secure payment intent creation and processing
- **Payment Sheet**: Native payment UI integration
- **Error Handling**: Comprehensive payment error handling
- **Currency Support**: Multi-currency payment processing
- **Metadata Tracking**: Transaction metadata for audit trails

**Key Banking Concepts:**
- Secure payment flow (client → backend → payment processor)
- PCI compliance considerations
- Payment intent pattern
- Error recovery strategies

### 2. Business Verification (KYC-like)
**File:** `lib/services/nip_verification_service.dart`

- **Format Validation**: Client-side NIP format and checksum validation
- **External API Verification**: Integration with business registry APIs (GUS BIR, VAT API)
- **Company Information Retrieval**: Verified business entity data
- **Batch Processing**: Bulk verification support
- **Error Handling**: Comprehensive verification error handling

**Key Banking Concepts:**
- KYC (Know Your Customer) processes
- Business account verification
- Multi-source data validation
- Compliance verification

### 3. Secure Storage
**File:** `lib/services/secure_storage_service.dart`

- **Encrypted Storage**: Android EncryptedSharedPreferences
- **Keychain Integration**: iOS Keychain storage
- **Type-Safe Operations**: Type-safe getters/setters
- **Credential Management**: Secure token and credential storage

**Key Banking Concepts:**
- Secure credential storage
- Encryption at rest
- Platform-specific security features
- Token management

### 4. API Client with Authentication
**File:** `lib/data/network/api_client.dart`

- **Bearer Token Authentication**: Secure API authentication
- **Request/Response Validation**: Input validation and error handling
- **Timeout Handling**: Request timeout management
- **Error Classification**: Structured error handling
- **Network Resilience**: Connection error handling

**Key Banking Concepts:**
- Secure API communication
- Authentication patterns
- Error handling strategies
- Network reliability

### 5. Points/Balance Management
**File:** `lib/services/points_service.dart`

- **Atomic Transactions**: All-or-nothing transaction operations
- **Balance Validation**: Prevents negative balances
- **Transaction Logging**: Complete audit trail
- **FIFO Expiration**: First-in-first-out point expiration
- **Statistics**: Transaction analytics

**Key Banking Concepts:**
- Transaction atomicity
- Balance management
- Audit trails
- Financial transaction patterns

### 6. BLoC State Management
**Files:** `lib/bloc/payment/`

- **Event-Driven Architecture**: Payment events and state management
- **State Transitions**: Payment flow state management
- **Error Handling**: State-based error management
- **Async Operations**: Handling async payment operations

**Key Banking Concepts:**
- State management patterns
- Event-driven architecture
- Payment flow orchestration
- UI state synchronization

### 7. Localization (i18n)
**File:** `lib/l10n/app_localizations.dart`

- **Multi-Language Support**: English and Polish
- **Localized Messages**: Error messages, UI text
- **Currency Formatting**: Locale-aware currency formatting
- **Date Formatting**: Locale-aware date/time formatting

**Key Banking Concepts:**
- Internationalization
- Localized error messages
- Currency localization
- Date/time localization

## 📁 Project Structure

```
portfolio_flutter_banking/
├── lib/
│   ├── bloc/
│   │   └── payment/
│   │       ├── payment_bloc.dart        # BLoC for payment state
│   │       ├── payment_event.dart      # Payment events
│   │       └── payment_state.dart      # Payment states
│   ├── data/
│   │   └── network/
│   │       ├── api_client.dart          # HTTP client with auth
│   │       └── api_exception.dart       # Error handling
│   ├── examples/
│   │   └── payment_example.dart         # BLoC + i18n example
│   ├── l10n/
│   │   └── app_localizations.dart       # Localization
│   ├── models/
│   │   └── nip_verification_models.dart # Data models
│   ├── services/
│   │   ├── payment_service.dart         # Stripe payment integration
│   │   ├── nip_verification_service.dart # Business verification
│   │   ├── secure_storage_service.dart  # Secure credential storage
│   │   └── points_service.dart          # Balance management
│   ├── utils/
│   │   ├── currency_utils.dart          # Currency formatting
│   │   ├── date_utils.dart              # Date/time utilities
│   │   ├── security_utils.dart          # Security utilities
│   │   └── validation_utils.dart        # Validation utilities
│   └── main.dart                        # App entry point
├── test/                                # Unit tests
├── pubspec.yaml                         # Dependencies
└── README.md                            # This file
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.7.0 or higher)
- Dart SDK (3.7.0 or higher)

### Installation

```bash
# Clone or extract this portfolio
cd portfolio_flutter_banking

# Install dependencies
flutter pub get
```

### Configuration

For payment processing, you'll need to configure Stripe:

1. Add your Stripe publishable key to your app configuration
2. Set up a backend endpoint at `/payment/create-payment-intent`
3. Configure your backend to handle Stripe webhooks

For API client:

1. Set your API base URL
2. Configure API key authentication
3. Set up authentication token management

## 💡 Usage Examples

### Payment Processing

```dart
final paymentService = PaymentService(
  backendBaseUrl: 'https://api.example.com',
);

try {
  await paymentService.pay(
    amount: 5000, // Amount in smallest currency unit (e.g., cents)
    currency: 'pln',
    metadata: {
      'order_id': '12345',
      'user_id': 'user_123',
    },
  );
  // Payment successful
} on PaymentException catch (e) {
  // Handle payment error
  print('Payment failed: ${e.message}');
}
```

### Business Verification (KYC)

```dart
final apiClient = ApiClient(
  baseUrl: 'https://api.example.com',
  apiKey: 'your-api-key',
);

final verificationService = NipVerificationService(apiClient);

// Format validation
final formatResult = await verificationService.validateNipFormat('1234567890');
if (formatResult.isValid) {
  // Full verification
  final verificationResult = await verificationService.verifyNip(
    '1234567890',
    expectedName: 'Company Name',
  );
  
  if (verificationResult.isValid && verificationResult.company != null) {
    print('Company verified: ${verificationResult.company!.name}');
  }
}
```

### Secure Storage

```dart
// Store authentication token
await SecureStorageService.setString('auth_token', 'your-token');

// Retrieve token
final token = await SecureStorageService.getString('auth_token');

// Store sensitive user data
await SecureStorageService.setString('user_id', 'user_123');
```

### Balance Management

```dart
final pointsService = PointsService();

// Add points (purchase)
await pointsService.adjustPoints(
  userId: 'user_123',
  amount: 1000,
  type: 'purchased',
  source: 'purchase',
  packageId: 'package_1',
  expiresInDays: 180,
);

// Spend points
await pointsService.adjustPoints(
  userId: 'user_123',
  amount: -500,
  type: 'spent',
  source: 'service_payment',
);

// Get balance
final balance = pointsService.getBalance('user_123');

// Get statistics
final stats = pointsService.getStatistics('user_123');
```

### BLoC State Management

```dart
// Setup BLoC
final paymentService = PaymentService(backendBaseUrl: 'https://api.example.com');
final paymentBloc = PaymentBloc(paymentService: paymentService);

// Initiate payment
paymentBloc.add(const PaymentInitiated(
  amount: 5000,
  currency: 'pln',
  metadata: {'order_id': '12345'},
));

// Listen to state changes
paymentBloc.stream.listen((state) {
  if (state is PaymentSuccess) {
    print('Payment successful: ${state.paymentIntentId}');
  } else if (state is PaymentFailure) {
    print('Payment failed: ${state.error}');
  }
});
```

### Localization

```dart
// Get localized strings
final localizations = AppLocalizations.of(context)!;

// Use localized text
Text(localizations.paymentTitle);
Text(localizations.paymentSuccess);
Text(localizations.paymentError('Network error'));

// Format currency
final formatted = localizations.formatCurrency(5000, 'PLN');
// English: "50.00 zł"
// Polish: "50,00 zł"

// Format dates
final dateFormatted = localizations.formatDate(DateTime.now());
// English: "Jan 15, 2024"
// Polish: "15 sty 2024"
```

## 🧪 Testing

Run tests with:

```bash
flutter test
```

## 📖 BLoC & Localization

For detailed documentation on BLoC pattern and localization implementation, see:

- **[BLOC_AND_LOCALIZATION.md](BLOC_AND_LOCALIZATION.md)** - Comprehensive guide on BLoC and i18n

### Quick Examples

**BLoC Usage:**
```dart
// Create and use BLoC
final paymentBloc = PaymentBloc(paymentService: paymentService);
paymentBloc.add(const PaymentInitiated(amount: 5000, currency: 'pln'));

// Listen to state changes
paymentBloc.stream.listen((state) {
  // Handle state changes
});
```

**Localization Usage:**
```dart
// Get localized strings
final localizations = AppLocalizations.of(context)!;
Text(localizations.paymentTitle); // "Payment" or "Płatność"

// Format currency
localizations.formatCurrency(5000, 'PLN'); // "50.00 zł"
```

## 📚 Key Banking Software Concepts Demonstrated

1. **Security**
   - Encrypted storage
   - Secure API communication
   - Token-based authentication
   - Payment security (PCI considerations)

2. **Transaction Management**
   - Atomic operations
   - Balance validation
   - Transaction logging
   - Audit trails

3. **Compliance**
   - KYC verification
   - Business entity validation
   - Data validation
   - Error handling

4. **Reliability**
   - Error handling
   - Timeout management
   - Network resilience
   - Transaction rollback

5. **Architecture**
   - Service layer pattern
   - Separation of concerns
   - Type safety
   - Error classification

## 🎯 Interview Talking Points

When discussing this portfolio in interviews:

1. **Payment Processing**
   - Explain the secure payment flow
   - Discuss PCI compliance considerations
   - Talk about error handling strategies
   - Mention payment intent pattern

2. **KYC/Verification**
   - Explain the verification process
   - Discuss multi-source validation
   - Talk about compliance requirements
   - Mention batch processing capabilities

3. **Security**
   - Explain encrypted storage implementation
   - Discuss platform-specific security features
   - Talk about token management
   - Mention secure API communication

4. **Transaction Management**
   - Explain atomic transaction operations
   - Discuss balance validation
   - Talk about audit trail creation
   - Mention FIFO expiration logic

5. **Error Handling**
   - Explain error classification
   - Discuss user-friendly error messages
   - Talk about error recovery strategies
   - Mention network resilience

## 📝 Notes

- This is a **portfolio/demonstration** project extracted from production code
- Some services use simplified implementations (e.g., in-memory storage for points)
- In production, these would use proper databases and transaction systems
- All code follows Flutter/Dart best practices
- Error handling is comprehensive and production-ready

## 🔒 Security Considerations

- Never commit API keys or secrets to version control
- Use environment variables for sensitive configuration
- Implement proper token refresh mechanisms
- Follow PCI DSS guidelines for payment processing
- Use encrypted storage for all sensitive data
- Implement proper authentication and authorization

## 📄 License

This portfolio code is for demonstration purposes only.

---

**Created for:** Banking Software Developer Interview Portfolio  
**Technology Stack:** Flutter, Dart  
**Focus Areas:** Payment Processing, KYC Verification, Security, Transaction Management
