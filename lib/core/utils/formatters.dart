import 'package:intl/intl.dart';

final NumberFormat _currency =
    NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);

final DateFormat _date = DateFormat('d MMM yyyy');

String formatPrice(num value) => _currency.format(value);

String formatDate(DateTime date) => _date.format(date);
