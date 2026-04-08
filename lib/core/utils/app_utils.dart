import 'package:intl/intl.dart';
import 'package:mobi_kio/core/constants/app_constants.dart';

class AppUtils {
  // Currency Formatting
  static String formatPrice(double price) {
    try {
      return '${AppConstants.currencySymbol}${price.toStringAsFixed(2)}';
    } catch (e) {
      return '${AppConstants.currencySymbol} 0.00';
    }
  }

  // Date Formatting
  static String formatDate(DateTime date) {
    try {
      return DateFormat('dd MMM yyyy').format(date);
    } catch (e) {
      return '';
    }
  }

  // Time Formatting
  static String formatTime(DateTime dateTime) {
    try {
      return DateFormat('hh:mm a').format(dateTime);
    } catch (e) {
      return '';
    }
  }

  // DateTime formatting
  static String formatDateTime(DateTime dateTime) {
    try {
      return DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
    } catch (e) {
      return '';
    }
  }

  // Validate Email
  static bool isValidEmail(String email) {
    try {
      final emailRegex = RegExp(
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
      );
      return emailRegex.hasMatch(email);
    } catch (e) {
      return false;
    }
  }

  // Validate Phone
  static bool isValidPhone(String phone) {
    try {
      final phoneRegex = RegExp(r'^[0-9]{10,}$');
      return phoneRegex.hasMatch(phone.replaceAll(RegExp(r'[^\d]'), ''));
    } catch (e) {
      return false;
    }
  }

  // Validate Password
  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  // Truncate Text
  static String truncateText(String text, int maxLength) {
    if (text.length > maxLength) {
      return '${text.substring(0, maxLength)}...';
    }
    return text;
  }

  // Calculate Discount Percentage
  static int calculateDiscountPercentage(double originalPrice, double discountedPrice) {
    if (originalPrice == 0) return 0;
    return (((originalPrice - discountedPrice) / originalPrice) * 100).toInt();
  }

  // Calculate Total with Tax
  static double calculateTotalWithTax(double subtotal, {double taxPercentage = 20}) {
    return subtotal + (subtotal * taxPercentage / 100);
  }

  // Get Rating Color based on score
  static String getRatingCategory(double rating) {
    if (rating >= 4.5) return 'Excellent';
    if (rating >= 4.0) return 'Very Good';
    if (rating >= 3.5) return 'Good';
    if (rating >= 3.0) return 'Fair';
    return 'Poor';
  }
}
