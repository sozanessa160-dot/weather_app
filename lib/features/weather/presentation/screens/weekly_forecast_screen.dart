import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:weather_app/core/utils/weather_theme.dart';
import 'package:weather_app/features/weather/domain/entities/day_entity.dart';

class WeeklyForecastScreen extends StatelessWidget {
  final List<DayEntity> days;
  final bool isCelsius;

  const WeeklyForecastScreen({
    Key? key,
    required this.days,
    required this.isCelsius,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';
    final first = days.isNotEmpty ? days.first : null;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('weekly.forecast'.tr()),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: WeatherTheme.gradient(first?.icon, first?.conditions),
          ),
        ),
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            20,
            MediaQuery.of(context).padding.top + kToolbarHeight + 8,
            20,
            32,
          ),
          children: [
            for (final day in days)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _DayTile(
                  day: day,
                  isCelsius: isCelsius,
                  isArabic: isArabic,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _DayTile extends StatelessWidget {
  final DayEntity day;
  final bool isCelsius;
  final bool isArabic;

  const _DayTile({
    required this.day,
    required this.isCelsius,
    required this.isArabic,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => context.push('/day-details', extra: {
          'day': day,
          'isCelsius': isCelsius,
        }),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      WeatherTheme.formatDate(day.datetime, isArabic: isArabic),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      day.conditions.split(',').first,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Image.asset(
                WeatherTheme.iconPath(day.icon),
                width: 34,
                height: 34,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.cloud, color: Colors.white, size: 30),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    WeatherTheme.formatTemp(day.tempmax, isCelsius: isCelsius),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    WeatherTheme.formatTemp(day.tempmin, isCelsius: isCelsius),
                    style: const TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right, color: Colors.white38, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}