import 'package:weather_app/features/weather/domain/entities/day_entity.dart';
import 'package:weather_app/features/weather/domain/entities/hour_entity.dart';
import 'package:weather_app/features/weather/domain/entities/weather_alert_entity.dart';

class WeatherEntity {
  final String address;
  final String timezone;
  final String? description;
  final double latitude;
  final double longitude;

  final DayEntity today;
  final HourEntity current;
  final List<HourEntity> hours;
  final List<DayEntity> days;
  final List<WeatherAlertEntity> alerts;

  const WeatherEntity({
    required this.address,
    required this.timezone,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.today,
    required this.current,
    required this.hours,
    required this.days,
    required this.alerts,
  });
}
