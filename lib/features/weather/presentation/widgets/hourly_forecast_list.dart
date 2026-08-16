import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/core/utils/weather_theme.dart';
import 'package:weather_app/core/widgets/glass_card.dart';
import 'package:weather_app/features/weather/domain/entities/hour_entity.dart';

class HourlyForecastList extends StatelessWidget {
  final List<HourEntity> hours;
  final bool isCelsius;
  final String? title;
  final bool filterRemaining;

  const HourlyForecastList({
    Key? key,
    required this.hours,
    required this.isCelsius,
    this.title,
    this.filterRemaining = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<HourEntity> displayHours = hours;
    if (filterRemaining) {
      final now = DateTime.now();
      final remaining = hours.where((h) {
        final parts = h.datetime.split(':');
        if (parts.isEmpty) return true;
        final hour = int.tryParse(parts.first) ?? 0;
        return hour >= now.hour;
      }).toList();
      displayHours = remaining.length >= 6 ? remaining : hours;
    }

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.schedule, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title ?? 'hourly.forecast'.tr(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 120,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: displayHours.length,
              separatorBuilder: (_, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final hour = displayHours[index];
                final parts = hour.datetime.split(':');
                final label = parts.isEmpty
                    ? ''
                    : (int.tryParse(parts.first) ?? 0).toHourLabel(
                        isArabic: context.locale.languageCode == 'ar',
                      );
                return _HourItem(hour: hour, label: label, isCelsius: isCelsius);
              },
            ),
          ),
        ],
      ),
    );
  }
}

extension on int {
  String toHourLabel({required bool isArabic}) {
    final hour = this % 24;
    if (hour == 0) return isArabic ? '12 ليلاً' : '12 AM';
    if (hour < 12) return isArabic ? '$hour صباحاً' : '$hour AM';
    if (hour == 12) return isArabic ? '12 ظهراً' : '12 PM';
    return isArabic ? '${hour - 12} مساءً' : '${hour - 12} PM';
  }
}

class _HourItem extends StatelessWidget {
  final HourEntity hour;
  final String label;
  final bool isCelsius;

  const _HourItem({
    required this.hour,
    required this.label,
    required this.isCelsius,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70,
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 10),
          Image.asset(
            WeatherTheme.iconPath(hour.icon),
            width: 38,
            height: 38,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.cloud, color: Colors.white, size: 34),
          ),
          const SizedBox(height: 8),
          Text(
            WeatherTheme.formatTemp(hour.temp, isCelsius: isCelsius),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}
