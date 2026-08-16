import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/core/utils/weather_theme.dart';
import 'package:weather_app/features/weather/domain/entities/day_entity.dart';
import 'package:weather_app/features/weather/presentation/widgets/hourly_forecast_list.dart';
import 'package:weather_app/features/weather/presentation/widgets/weather_details_grid.dart';

class DayDetailsScreen extends StatelessWidget {
  final DayEntity day;
  final bool isCelsius;

  const DayDetailsScreen({
    Key? key,
    required this.day,
    required this.isCelsius,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';
    final gradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: WeatherTheme.gradient(day.icon, day.conditions),
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(WeatherTheme.formatDate(day.datetime, isArabic: isArabic)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: DecoratedBox(
        decoration: BoxDecoration(gradient: gradient),
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            20,
            MediaQuery.of(context).padding.top + kToolbarHeight + 8,
            20,
            32,
          ),
          children: [
            const SizedBox(height: 16),
            Center(
              child: Column(
                children: [
                  Image.asset(
                    WeatherTheme.iconPath(day.icon),
                    width: 120,
                    height: 120,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.wb_sunny,
                            color: Colors.white, size: 100),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    day.conditions,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.arrow_downward,
                          color: Colors.white70, size: 18),
                      Text(
                        ' ${WeatherTheme.formatTemp(day.tempmin, isCelsius: isCelsius)}',
                        style:
                            const TextStyle(color: Colors.white, fontSize: 17),
                      ),
                      const SizedBox(width: 20),
                      const Icon(Icons.arrow_upward,
                          color: Colors.white70, size: 18),
                      Text(
                        ' ${WeatherTheme.formatTemp(day.tempmax, isCelsius: isCelsius)}',
                        style:
                            const TextStyle(color: Colors.white, fontSize: 17),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            if (day.hours.isNotEmpty) ...[
              HourlyForecastList(
                hours: day.hours,
                isCelsius: isCelsius,
                title: 'hourly.dayHours'.tr(),
                filterRemaining: false,
              ),
              const SizedBox(height: 20),
            ],
            WeatherDetailsGrid(
              day: day,
              isCelsius: isCelsius,
            ),
          ],
        ),
      ),
    );
  }
}