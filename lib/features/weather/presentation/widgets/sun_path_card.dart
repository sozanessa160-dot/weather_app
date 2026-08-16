import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/core/utils/weather_theme.dart';
import 'package:weather_app/core/widgets/glass_card.dart';

class SunPathCard extends StatelessWidget {
  final String sunrise;
  final String sunset;

  const SunPathCard({Key? key, required this.sunrise, required this.sunset})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';
    final progress = WeatherTheme.sunProgress(sunrise, sunset);

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.wb_twilight, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Text(
                'sunpath.title'.tr(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Text(
                '${'sunpath.dayLength'.tr()} ${WeatherTheme.formatDayLength(sunrise, sunset, isArabic: isArabic)}',
                style: const TextStyle(color: Colors.white60, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 6,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFFf6d365).withValues(alpha: 0.4),
                          const Color(0xFFfda085).withValues(alpha: 0.4),
                        ],
                      ),
                    ),
                  ),
                  const Positioned(
                    left: 0,
                    bottom: 12,
                    child: _SunIcon(
                      icon: Icons.wb_sunny,
                      color: Color(0xFFf6d365),
                    ),
                  ),
                  Positioned(
                    left: width - 28,
                    bottom: 12,
                    child: const _SunIcon(
                      icon: Icons.nights_stay,
                      color: Colors.white70,
                    ),
                  ),
                  Positioned(
                    left: (progress * width) - 16,
                    bottom: 16,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFFf6d365), Color(0xFFfda085)],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFfda085)
                                .withValues(alpha: 0.6),
                            blurRadius: 16,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.wb_sunny,
                        size: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Positioned(
                    left: (progress * width) - 30,
                    top: 42,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'sunpath.now'.tr(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 56),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'header.sunrise'.tr(),
                    style:
                        const TextStyle(color: Colors.white60, fontSize: 12),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    sunrise.isEmpty
                        ? '--'
                        : WeatherTheme.formatTime(sunrise, isArabic: isArabic),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'header.sunset'.tr(),
                    style:
                        const TextStyle(color: Colors.white60, fontSize: 12),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    sunset.isEmpty
                        ? '--'
                        : WeatherTheme.formatTime(sunset, isArabic: isArabic),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SunIcon extends StatelessWidget {
  final IconData icon;
  final Color color;

  const _SunIcon({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Icon(icon, color: color, size: 28);
  }
}
