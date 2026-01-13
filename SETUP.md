# Setup Instructions

## Prerequisites

- Flutter SDK (3.7.0 or higher)
- Dart SDK (3.7.0 or higher)

## Installation

1. **Install dependencies:**
   ```bash
   cd portfolio_flutter_banking
   flutter pub get
   ```
   
   **Important:** If you see errors like "The method 'BlocProvider' isn't defined", make sure you've run `flutter pub get` to install the `flutter_bloc` package.

2. **Run the app:**
   ```bash
   flutter run
   ```

## Dependencies

The project uses the following key dependencies:

- **flutter_bloc**: State management (BLoC pattern)
- **flutter_stripe**: Payment processing
- **flutter_secure_storage**: Secure credential storage
- **http**: HTTP client
- **intl**: Internationalization
- **equatable**: Value equality

## Features Demonstrated

1. ✅ Payment Processing (Stripe)
2. ✅ Business Verification (KYC-like)
3. ✅ Secure Storage
4. ✅ API Client with Authentication
5. ✅ Balance/Transaction Management
6. ✅ **BLoC State Management** (NEW)
7. ✅ **Localization (i18n)** (NEW)
8. ✅ Utility Functions (Currency, Date, Security, Validation)

## Running Examples

The app includes example widgets demonstrating:
- BLoC pattern usage
- Localization
- Payment flow

Navigate to "View Payment Example" in the app to see BLoC and localization in action.

## Notes

- Some services require backend endpoints (payment, verification)
- For demo purposes, some services use mock implementations
- All code is production-ready and follows Flutter best practices
