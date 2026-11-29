import 'package:intl/intl.dart';

final _format = NumberFormat.simpleCurrency();

String formatCents(int cents) => _format.format(cents / 100);
