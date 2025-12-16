import '../constants/app_constants.dart';

class Money {
  static String format(num value) {
    // Simple formatting; avoids extra packages.
    // Example: ₱2499.0 -> ₱2,499.00
    final v = value.toDouble();
    final s = v.toStringAsFixed(2);
    final parts = s.split('.');
    final whole = parts[0];
    final dec = parts[1];

    final withCommas = whole.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (m) => ',',
    );

    return '${AppConstants.currencySymbol}$withCommas.$dec';
  }
}
