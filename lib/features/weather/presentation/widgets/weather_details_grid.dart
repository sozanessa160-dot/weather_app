import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/core/utils/weather_theme.dart';
import 'package:weather_app/core/widgets/glass_card.dart';
import 'package:weather_app/features/weather/domain/entities/day_entity.dart';

class WeatherDetailsGrid extends StatelessWidget {
  final DayEntity day;
  final bool isCelsius;
  final bool isKmh;

  const WeatherDetailsGrid({
    Key? key,
    required this.day,
    required this.isCelsius,
    this.isKmh = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';
    final items = <_DetailItem>[
      _DetailItem(
        icon: Icons.thermostat,
        label: 'details.feelsLike'.tr(),
        value: WeatherTheme.formatTemp(day.feelslike, isCelsius: isCelsius),
      ),
      _DetailItem(
        icon: Icons.water_drop_outlined,
        label: 'details.humidity'.tr(),
        value: '${day.humidity}%',
      ),
      _DetailItem(
        icon: Icons.air,
        label: 'details.windSpeed'.tr(),
        value: WeatherTheme.formatSpeed(day.windspeed, isKmh: isKmh),
      ),
      _DetailItem(
        icon: Icons.explore_outlined,
        label: 'details.windDirection'.tr(),
        value: WeatherTheme.windDirection(day.winddir, isArabic: isArabic),
      ),
      _DetailItem(
        icon: Icons.wb_sunny_outlined,
        label: 'details.uvIndex'.tr(),
        value: '${day.uvindex}',
        valueColor: WeatherTheme.uvColor(day.uvindex),
      ),
      _DetailItem(
        icon: Icons.beach_access_outlined,
        label: 'details.rainProb'.tr(),
        value: '${day.precipProb}%',
      ),
      _DetailItem(
        icon: Icons.umbrella_outlined,
        label: 'details.precipitation'.tr(),
        value: WeatherTheme.formatPrecip(day.precip, isArabic: isArabic),
      ),
      _DetailItem(
        icon: Icons.cloud_outlined,
        label: 'details.cloudCover'.tr(),
        value: '${day.cloudcover}%',
      ),
      _DetailItem(
        icon: Icons.speed,
        label: 'details.pressure'.tr(),
        value: WeatherTheme.formatPressure(day.pressure),
      ),
      _DetailItem(
        icon: Icons.grain,
        label: 'details.dewPoint'.tr(),
        value: WeatherTheme.formatTemp(day.dew, isCelsius: isCelsius),
      ),
      _DetailItem(
        icon: Icons.visibility_outlined,
        label: 'details.visibility'.tr(),
        value: '${day.visibility.round()} km',
      ),
      _DetailItem(
        icon: Icons.wb_twilight,
        label: 'header.sunrise'.tr(),
        value: day.sunrise.isEmpty
            ? '--'
            : WeatherTheme.formatTime(day.sunrise, isArabic: isArabic),
      ),
      _DetailItem(
        icon: Icons.nights_stay_outlined,
        label: 'header.sunset'.tr(),
        value: day.sunset.isEmpty
            ? '--'
            : WeatherTheme.formatTime(day.sunset, isArabic: isArabic),
      ),
    ];

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.grid_view, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Text(
                'details.title'.tr(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 2.4,
            children: items.map((item) => _DetailTile(item: item)).toList(),
          ),
        ],
      ),
    );
  }
}

class _DetailItem {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const _DetailItem({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });
}

class _DetailTile extends StatelessWidget {
  final _DetailItem item;

  const _DetailTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
      ),
      child: Row(
        children: [
          Icon(item.icon,
              color: item.valueColor ?? Colors.white, size: 22),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                item.label,
                style: const TextStyle(color: Colors.white60, fontSize: 11),
              ),
              const SizedBox(height: 2),
              Text(
                item.value,
                style: TextStyle(
                  color: item.valueColor ?? Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
