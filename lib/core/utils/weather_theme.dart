import 'package:flutter/material.dart';
import 'package:weather_app/core/config/constants/app_images.dart';

class WeatherTheme {
  WeatherTheme._();

  static String iconPath(String? icon) {
    switch (icon?.toLowerCase()) {
      case 'thunderstorm':
        return AppImages.thunderstorm;
      case 'rain':
      case 'showers-day':
      case 'showers-night':
        return AppImages.rainy;
      case 'snow':
      case 'snow-showers-day':
      case 'snow-showers-night':
        return AppImages.snow;
      case 'cloudy':
      case 'fog':
      case 'wind':
      case 'partly-cloudy-day':
      case 'partly-cloudy-night':
        return AppImages.cloudy;
      case 'clear-day':
      case 'clear-night':
      default:
        return AppImages.clear;
    }
  }

  static List<Color> gradient(String? icon, String? conditions) {
    final String key = (icon ?? conditions ?? '').toLowerCase();

    if (key.contains('thunder')) {
      return const [Color(0xFF3A1C71), Color(0xFF5B247A), Color(0xFF1B1B3A)];
    }
    if (key.contains('snow')) {
      return const [Color(0xFF34507B), Color(0xFF7C93B8)];
    }
    if (key.contains('rain') ||
        key.contains('showers') ||
        key.contains('drizzle')) {
      return const [Color(0xFF243B55), Color(0xFF141E30)];
    }
    if (key.contains('fog') || key.contains('mist') || key.contains('wind')) {
      return const [Color(0xFF606c88), Color(0xFF3f4c6b)];
    }
    if (key.contains('cloudy')) {
      return const [Color(0xFF536976), Color(0xFF292E49)];
    }
    if (key.contains('partly') && key.contains('night')) {
      return const [Color(0xFF232526), Color(0xFF414345)];
    }
    if (key.contains('partly')) {
      return const [Color(0xFF2E7BC4), Color(0xFF6FD1F2)];
    }
    if (key.contains('night')) {
      return const [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)];
    }
    return const [Color(0xFFf6d365), Color(0xFFfda085)];
  }

  static Color seedColor(String? icon, String? conditions) {
    final key = (icon ?? conditions ?? '').toLowerCase();

    if (key.contains('thunder')) return Colors.deepPurple;
    if (key.contains('snow')) return Colors.lightBlue;
    if (key.contains('rain') ||
        key.contains('showers') ||
        key.contains('drizzle')) {
      return Colors.indigo;
    }
    if (key.contains('cloudy') ||
        key.contains('fog') ||
        key.contains('wind')) {
      return Colors.blueGrey;
    }
    if (key.contains('night')) return Colors.indigo;
    return Colors.orange;
  }

  static String formatTemp(double celsius, {required bool isCelsius}) {
    final int value =
        isCelsius ? celsius.round() : (celsius * 9 / 5 + 32).round();
    return '$value°';
  }

  static String formatSpeed(double kmh, {bool isKmh = true}) {
    if (!isKmh) {
      return '${(kmh * 0.621371).round()} mph';
    }
    return '${kmh.round()} km/h';
  }

  static String formatTime(String time, {required bool isArabic}) {
    final parts = time.split(':');
    if (parts.length < 2) return time;
    final h = int.tryParse(parts[0]) ?? 0;
    final m = parts[1];
    final period =
        isArabic ? (h >= 12 ? 'م' : 'ص') : (h >= 12 ? 'PM' : 'AM');
    final h12 = h % 12 == 0 ? 12 : h % 12;
    return '$h12:$m $period';
  }

  static String formatDate(String date, {required bool isArabic}) {
    final parsed = DateTime.tryParse(date);
    if (parsed == null) return date;
    if (!isArabic) {
      const months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
      ];
      const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      return '${days[parsed.weekday - 1]}, ${parsed.day} ${months[parsed.month - 1]}';
    }
    const months = [
      'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
    ];
    const weekdays = [
      'الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'
    ];
    return '${weekdays[parsed.weekday - 1]}، ${parsed.day} ${months[parsed.month - 1]}';
  }

  static String formatPressure(double pressure) => '${pressure.round()} hPa';

  static String formatPrecip(double precip, {required bool isArabic}) {
    final unit = isArabic ? 'مم' : 'mm';
    return '${precip.toStringAsFixed(1)} $unit';
  }

  static String windDirection(double degrees, {required bool isArabic}) {
    final List<String> en = [
      'N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW',
    ];
    final List<String> ar = [
      'شمال', 'شمال شرقي', 'شرق', 'جنوب شرقي',
      'جنوب', 'جنوب غربي', 'غرب', 'شمال غربي',
    ];
    final index = ((degrees % 360) / 45).round() % 8;
    return isArabic ? ar[index] : en[index];
  }

  static int _timeToMinutes(String time) {
    final parts = time.split(':');
    if (parts.length < 2) return -1;
    final h = int.tryParse(parts[0]) ?? 0;
    final m = int.tryParse(parts[1]) ?? 0;
    return h * 60 + m;
  }

  static String formatDayLength(
    String sunrise,
    String sunset, {
    required bool isArabic,
  }) {
    final s = _timeToMinutes(sunrise);
    final e = _timeToMinutes(sunset);
    if (s < 0 || e < 0) return isArabic ? '--' : '--';
    final diff = (e - s).abs();
    final hours = diff ~/ 60;
    final mins = diff % 60;
    return isArabic ? '$hours س $mins د' : '${hours}h ${mins}m';
  }

  static double sunProgress(String sunrise, String sunset) {
    final s = _timeToMinutes(sunrise);
    final e = _timeToMinutes(sunset);
    if (s < 0 || e <= s) return 0;
    final now = DateTime.now();
    final current = now.hour * 60 + now.minute;
    return ((current - s) / (e - s)).clamp(0.0, 1.0);
  }

  static Color uvColor(int uv) {
    if (uv <= 2) return const Color(0xFF43A047);
    if (uv <= 5) return const Color(0xFFFDD835);
    if (uv <= 7) return const Color(0xFFFB8C00);
    if (uv <= 10) return const Color(0xFFE53935);
    return const Color(0xFF8E24AA);
  }

  static String uvLabel(int uv, {required bool isArabic}) {
    if (uv <= 2) return isArabic ? 'منخفض' : 'Low';
    if (uv <= 5) return isArabic ? 'متوسط' : 'Moderate';
    if (uv <= 7) return isArabic ? 'عالي' : 'High';
    if (uv <= 10) return isArabic ? 'عالٍ جداً' : 'Very High';
    return isArabic ? 'شديد' : 'Extreme';
  }
}
