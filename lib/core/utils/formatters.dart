import 'package:intl/intl.dart';

class Formatters {
  static String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  static String formatDateShort(DateTime date) {
    return DateFormat('dd MMM').format(date);
  }

  static String formatWeight(double weight) {
    return '${weight.toStringAsFixed(1)} kg';
  }

  static String formatMeasurement(double cm) {
    return '${cm.toStringAsFixed(1)} cm';
  }
}
