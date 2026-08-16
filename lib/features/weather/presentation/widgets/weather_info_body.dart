import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:weather_app/core/utils/weather_theme.dart';
import 'package:weather_app/features/weather/domain/entities/day_entity.dart';
import 'package:weather_app/features/weather/domain/entities/weather_alert_entity.dart';
import 'package:weather_app/features/weather/domain/entities/weather_entity.dart';
import 'package:weather_app/features/weather/presentation/cubits/weather_cubit.dart';
import 'package:weather_app/features/weather/presentation/widgets/daily_forecast_list.dart';
import 'package:weather_app/features/weather/presentation/widgets/favorites_bar.dart';
import 'package:weather_app/features/weather/presentation/widgets/hourly_forecast_list.dart';
import 'package:weather_app/features/weather/presentation/widgets/live_clock.dart';
import 'package:weather_app/features/weather/presentation/widgets/smart_tip_card.dart';
import 'package:weather_app/features/weather/presentation/widgets/sun_path_card.dart';
import 'package:weather_app/features/weather/presentation/widgets/uv_index_card.dart';
import 'package:weather_app/features/weather/presentation/widgets/weather_details_grid.dart';

class WeatherInfoBody extends StatelessWidget {
  const WeatherInfoBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<WeatherCubit>();
    final state = context.watch<WeatherCubit>().state;
    final weatherModel = state.weather!;
    final isCelsius = state.isCelsius;
    final isKmh = state.isKmh;

    final gradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: WeatherTheme.gradient(
        weatherModel.current.icon,
        weatherModel.today.conditions,
      ),
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(gradient: gradient),
      child: RefreshIndicator(
        color: Colors.white,
        backgroundColor: Colors.white24,
        onRefresh: () => cubit.refreshWeather(),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            20,
            MediaQuery.of(context).padding.top + kToolbarHeight + 12,
            20,
            32,
          ),
          children: [
            if (state.favoriteCities.isNotEmpty) ...[
              FavoritesBar(
                cities: state.favoriteCities,
                currentCity: weatherModel.address,
                onSelect: (city) => cubit.getWeather(address: city),
              ),
              const SizedBox(height: 20),
            ],
            _CurrentHeader(
              weather: weatherModel,
              isCelsius: isCelsius,
            ),
            const SizedBox(height: 20),
            if (weatherModel.alerts.isNotEmpty) ...[
              _AlertsSection(alerts: weatherModel.alerts),
              const SizedBox(height: 20),
            ],
            SmartTipCard(weather: weatherModel),
            const SizedBox(height: 20),
            UvIndexCard(uvIndex: weatherModel.today.uvindex),
            const SizedBox(height: 20),
            SunPathCard(
              sunrise: weatherModel.today.sunrise,
              sunset: weatherModel.today.sunset,
            ),
            const SizedBox(height: 24),
            if (weatherModel.hours.isNotEmpty) ...[
              HourlyForecastList(
                hours: weatherModel.hours,
                isCelsius: isCelsius,
              ),
              const SizedBox(height: 24),
            ],
            if (weatherModel.days.isNotEmpty) ...[
              DailyForecastList(
                days: weatherModel.days,
                isCelsius: isCelsius,
                onDayTap: (day) => _openDayDetails(
                  context,
                  day,
                  isCelsius,
                ),
                onTap: () => _openWeekly(
                  context,
                  weatherModel.days,
                  isCelsius,
                ),
              ),
              const SizedBox(height: 24),
            ],
            WeatherDetailsGrid(
              day: weatherModel.today,
              isCelsius: isCelsius,
              isKmh: isKmh,
            ),
          ],
        ),
      ),
    );
  }

  void _openDayDetails(
    BuildContext context,
    DayEntity day,
    bool isCelsius,
  ) {
    context.push('/day-details', extra: {
      'day': day,
      'isCelsius': isCelsius,
    });
  }

  void _openWeekly(
    BuildContext context,
    List<DayEntity> days,
    bool isCelsius,
  ) {
    context.push('/weekly', extra: {
      'days': days,
      'isCelsius': isCelsius,
    });
  }
}

class _CurrentHeader extends StatelessWidget {
  final WeatherEntity weather;
  final bool isCelsius;

  const _CurrentHeader({required this.weather, required this.isCelsius});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<WeatherCubit>();
    final isFav = cubit.isFavorite(weather.address);

    return Column(
      children: [
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.location_on, color: Colors.white, size: 22),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                weather.address,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
              ),
            ),
            IconButton(
              tooltip: isFav ? 'favorite.remove'.tr() : 'favorite.add'.tr(),
              onPressed: () => cubit.toggleFavorite(weather.address),
              icon: Icon(
                isFav ? Icons.star : Icons.star_border,
                color: isFav ? Colors.amber : Colors.white70,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Column(
          children: [
            Text(
              _formatDate(weather.today.datetime,
                  isArabic: context.locale.languageCode == 'ar'),
              style: const TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const LiveClock(),
          ],
        ),
        const SizedBox(height: 24),
        Image.asset(
          WeatherTheme.iconPath(weather.current.icon),
          width: 140,
          height: 140,
          errorBuilder: (context, error, stackTrace) => const Icon(
            Icons.wb_sunny,
            color: Colors.white,
            size: 120,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          WeatherTheme.formatTemp(weather.current.temp, isCelsius: isCelsius),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 76,
            fontWeight: FontWeight.w200,
            height: 1.1,
            shadows: [
              Shadow(
                color: Colors.black26,
                blurRadius: 12,
                offset: Offset(0, 4),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          weather.today.conditions,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          '${'header.feelsLike'.tr()} ${WeatherTheme.formatTemp(weather.current.feelslike, isCelsius: isCelsius)}',
          style: const TextStyle(color: Colors.white70, fontSize: 15),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.arrow_upward, color: Colors.white70, size: 18),
            Text(
              ' ${WeatherTheme.formatTemp(weather.today.tempmax, isCelsius: isCelsius)}',
              style: const TextStyle(color: Colors.white, fontSize: 17),
            ),
            const SizedBox(width: 16),
            const Icon(Icons.arrow_downward, color: Colors.white70, size: 18),
            Text(
              ' ${WeatherTheme.formatTemp(weather.today.tempmin, isCelsius: isCelsius)}',
              style: const TextStyle(color: Colors.white, fontSize: 17),
            ),
          ],
        ),
      ],
    );
  }

  String _formatDate(String date, {required bool isArabic}) {
    final parsed = DateTime.tryParse(date);
    if (parsed == null) return date;
    if (!isArabic) {
      const enMonths = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
      ];
      const enDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      return '${enDays[parsed.weekday - 1]}, ${parsed.day} ${enMonths[parsed.month - 1]} ${parsed.year}';
    }
    const months = [
      'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
    ];
    const weekdays = [
      'الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'
    ];
    return '${weekdays[parsed.weekday - 1]}، ${parsed.day} ${months[parsed.month - 1]} ${parsed.year}';
  }
}

class _AlertsSection extends StatelessWidget {
  final List<WeatherAlertEntity> alerts;

  const _AlertsSection({required this.alerts});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: alerts
          .map(
            (alert) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _AlertBanner(alert: alert),
            ),
          )
          .toList(),
    );
  }
}

class _AlertBanner extends StatelessWidget {
  final WeatherAlertEntity alert;

  const _AlertBanner({required this.alert});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFB74D).withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFFFB74D).withValues(alpha: 0.6),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.warning_amber_rounded,
              color: Color(0xFFFFB74D), size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  alert.event.isEmpty ? 'header.alert'.tr() : alert.event,
                  style: const TextStyle(
                    color: Color(0xFFFFD180),
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                if (alert.headline.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    alert.headline,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                  ),
                ],
                if (alert.severity.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    '${'header.severity'.tr()}: ${alert.severity}',
                    style: const TextStyle(
                        color: Colors.white60, fontSize: 12),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}


