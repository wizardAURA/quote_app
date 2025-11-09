import 'package:intl/intl.dart';

String formatCurrency(double amount) {
  final format = NumberFormat.currency(
    locale: 'en_IN', // For Rupees
    symbol: '₹', // For Rupees
    decimalDigits: 2,
  );
  return format.format(amount);
}
