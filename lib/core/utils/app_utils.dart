import 'package:intl/intl.dart';

/// 🛠️ App Utilities
class AppUtils {
  AppUtils._();

  /// Format Arabic Date
  static String formatArabicDate(DateTime date) {
    return DateFormat('yyyy/MM/dd', 'ar').format(date);
  }

  /// Format Arabic DateTime
  static String formatArabicDateTime(DateTime date) {
    return DateFormat('yyyy/MM/dd - HH:mm', 'ar').format(date);
  }

  /// Format Time Only
  static String formatTime(DateTime date) {
    return DateFormat('HH:mm', 'ar').format(date);
  }

  /// Get Day Name in Arabic
  static String getDayName(DateTime date) {
    return DateFormat('EEEE', 'ar').format(date);
  }

  /// Format Number with Arabic digits
  static String formatNumber(int number) {
    return NumberFormat('###,###', 'ar').format(number);
  }

  /// Truncate text
  static String truncate(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }
}

/// 🎨 Color Utilities
class ColorUtils {
  ColorUtils._();

  static Color fromHex(String hex) {
    final buffer = StringBuffer();
    if (hex.length == 6 || hex.length == 7) buffer.write('ff');
    buffer.write(hex.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }
}
