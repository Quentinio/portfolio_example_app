# Troubleshooting Guide

## Common Issues and Solutions

### Error: "The method 'BlocProvider' isn't defined"

**Cause:** The `flutter_bloc` package hasn't been installed yet.

**Solution:**
```bash
cd portfolio_flutter_banking
flutter pub get
```

After running `flutter pub get`, restart your IDE or run:
```bash
flutter clean
flutter pub get
```

### Error: "Target of URI doesn't exist: 'package:flutter_bloc/flutter_bloc.dart'"

**Cause:** Dependencies not installed or IDE cache issue.

**Solution:**
1. Run `flutter pub get`
2. Restart your IDE
3. If still not working, run:
   ```bash
   flutter clean
   flutter pub get
   ```

### Error: "The name 'PaymentState' isn't defined"

**Cause:** Import namespace issue. The code uses `payment_state.PaymentState` to avoid conflicts.

**Solution:** Make sure you're using the correct namespace:
```dart
import '../bloc/payment/payment_state.dart' as payment_state;

// Then use:
if (state is payment_state.PaymentSuccess) { ... }
```

### Error: "The name 'PaymentEvent' isn't defined"

**Cause:** Import namespace issue. The code uses `payment_event.PaymentEvent` to avoid conflicts.

**Solution:** Make sure you're using the correct namespace:
```dart
import '../bloc/payment/payment_event.dart' as payment_event;

// Then use:
context.read<PaymentBloc>().add(const payment_event.PaymentInitiated(...));
```

### Package Installation Issues

If `flutter pub get` fails:

1. **Check Flutter version:**
   ```bash
   flutter --version
   ```
   Should be 3.7.0 or higher.

2. **Update Flutter:**
   ```bash
   flutter upgrade
   ```

3. **Clear cache:**
   ```bash
   flutter clean
   flutter pub cache repair
   flutter pub get
   ```

### IDE Not Recognizing Packages

1. **Restart IDE** (VS Code, Android Studio, etc.)
2. **Run Flutter doctor:**
   ```bash
   flutter doctor
   ```
3. **Invalidate caches** (Android Studio):
   - File → Invalidate Caches / Restart

### Localization Not Working

1. **Check locale setup** in `main.dart`:
   ```dart
   localizationsDelegates: const [
     AppLocalizations.delegate,
     // ... other delegates
   ],
   supportedLocales: const [
     Locale('en', ''),
     Locale('pl', ''),
   ],
   ```

2. **Verify intl package** is installed:
   ```bash
   flutter pub get
   ```

### Still Having Issues?

1. Make sure you're in the correct directory:
   ```bash
   cd portfolio_flutter_banking
   ```

2. Verify all dependencies in `pubspec.yaml` are correct

3. Check Flutter/Dart SDK versions match requirements

4. Try a fresh clone and setup:
   ```bash
   flutter clean
   rm -rf .dart_tool
   rm -rf build
   flutter pub get
   ```

---

**Note:** Most errors are resolved by running `flutter pub get` and restarting your IDE.
