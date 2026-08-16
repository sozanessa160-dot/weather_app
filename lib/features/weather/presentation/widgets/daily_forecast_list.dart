import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/core/utils/weather_theme.dart';
import 'package:weather_app/core/widgets/glass_card.dart';
import 'package:weather_app/features/weather/domain/entities/day_entity.dart';

class DailyForecastList extends StatelessWidget {
  final List<DayEntity> days;
  final bool isCelsius;
  final void Function(DayEntity day)? onDayTap;
  final VoidCallback? onTap;

  const DailyForecastList({
    Key? key,
    required this.days,
    required this.isCelsius,
    this.onDayTap,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (days.isEmpty) return const SizedBox.shrink();
    final isArabic = context.locale.languageCode == 'ar';
    final minAll = days.map((d) => d.tempmin).reduce((a, b) => a < b ? a : b);
    final maxAll = days.map((d) => d.tempmax).reduce((a, b) => a > b ? a : b);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.calendar_month, color: Colors.white, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'daily.forecast'.tr(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Icon(Icons.chevron_right,
                      color: Colors.white54, size: 20),
                ],
              ),
              const SizedBox(height: 8),
              ...days.map(
                (day) => _DailyRow(
                  day: day,
                  isCelsius: isCelsius,
                  isArabic: isArabic,
                  onTap: onDayTap == null ? null : () => onDayTap!(day),
                  minAll: minAll,
                  maxAll: maxAll,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DailyRow extends StatelessWidget {
  final DayEntity day;
  final bool isCelsius;
  final bool isArabic;
  final VoidCallback? onTap;
  final double minAll;
  final double maxAll;

  const _DailyRow({
    required this.day,
    required this.isCelsius,
    required this.isArabic,
    this.onTap,
    required this.minAll,
    required this.maxAll,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    WeatherTheme.formatDate(day.datetime, isArabic: isArabic),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                  ),
                ),
                Image.asset(
                  WeatherTheme.iconPath(day.icon),
                  width: 30,
                  height: 30,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.cloud, color: Colors.white, size: 26),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 4,
                  child: Text(
                    day.conditions.split(',').first,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style:
                        const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ),
                Text(
                  WeatherTheme.formatTemp(day.tempmin, isCelsius: isCelsius),
                  style: const TextStyle(color: Colors.white60, fontSize: 14),
                ),
                const SizedBox(width: 8),
                Text(
                  WeatherTheme.formatTemp(day.tempmax, isCelsius: isCelsius),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_left, color: Colors.white38, size: 20),
              ],
            ),
            const SizedBox(height: 6),
            _TempRangeBar(
              minAll: minAll,
              maxAll: maxAll,
              min: day.tempmin,
              max: day.tempmax,
            ),
          ],
        ),
      ),
    );
  }
}

class _TempRangeBar extends StatelessWidget {
  final double minAll;
  final double maxAll;
  final double min;
  final double max;

  const _TempRangeBar({
    required this.minAll,
    required this.maxAll,
    required this.min,
    required this.max,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final total = constraints.maxWidth;
        final span = (maxAll - minAll).abs() < 0.01 ? 1.0 : maxAll - minAll;
        final start = ((min - minAll) / span) * total;
        final width = (((max - min) / span) * total).clamp(12.0, total);

        return Container(
          height: 4,
          margin: const EdgeInsets.symmetric(horizontal: 64),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Stack(
            children: [
              Positioned(
                left: start,
                right: (total - start - width).clamp(0, total),
                child: Container(
                  height: 4,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF56CCF2), Color(0xFF2F80ED)],
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
