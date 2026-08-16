import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/core/widgets/glass_card.dart';
import 'package:weather_app/features/weather/domain/entities/day_entity.dart';
import 'package:weather_app/features/weather/domain/entities/hour_entity.dart';
import 'package:weather_app/features/weather/domain/entities/weather_entity.dart';

class SmartTipCard extends StatelessWidget {
  final WeatherEntity weather;

  const SmartTipCard({Key? key, required this.weather}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final today = weather.today;
    final current = weather.current;
    final tip = _resolveTip(context, today, current);
    final color = tip.$2;

    return GlassCard(
      tint: color.withValues(alpha: 0.16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.25),
              shape: BoxShape.circle,
            ),
            child: Icon(tip.$1, color: color, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'smartTip.title'.tr(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tip.$3,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  (IconData, Color, String) _resolveTip(
    BuildContext context,
    DayEntity today,
    HourEntity current,
  ) {
    final key = '${today.conditions} ${today.icon} ${current.icon}'
        .toLowerCase();
    final wind = today.windspeed;
    final precipProb = today.precipProb;
    final uv = today.uvindex;

    final (IconData, Color) iconColor;
    String message;

    if (key.contains('snow')) {
      iconColor = (Icons.ac_unit, const Color(0xFF4FC3F7));
      message = 'smartTip.snow'.tr();
    } else if (today.tempmax >= 35) {
      iconColor = (Icons.local_fire_department, const Color(0xFFFF7043));
      message = 'smartTip.hot'.tr();
    } else if (today.tempmin <= 5) {
      iconColor = (Icons.thermostat, const Color(0xFF64B5F6));
      message = 'smartTip.cold'.tr();
    } else if (precipProb >= 50 || key.contains('rain')) {
      iconColor = (Icons.umbrella, const Color(0xFF4FC3F7));
      message = 'smartTip.rain'.tr();
    } else if (uv >= 7) {
      iconColor = (Icons.beach_access, const Color(0xFFFDD835));
      message = 'smartTip.uv'.tr();
    } else if (wind >= 40) {
      iconColor = (Icons.air, const Color(0xFF90A4AE));
      message = 'smartTip.wind'.tr();
    } else {
      iconColor = (Icons.wb_sunny, const Color(0xFFF6D365));
      message = 'smartTip.good'.tr();
    }

    return (iconColor.$1, iconColor.$2, message);
  }
}
