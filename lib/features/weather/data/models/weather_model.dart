import 'package:weather_app/features/weather/data/models/day_model.dart';
import 'package:weather_app/features/weather/data/models/hour_model.dart';
import 'package:weather_app/features/weather/data/models/weather_alert_model.dart';
import 'package:weather_app/features/weather/domain/entities/weather_entity.dart';

class WeatherModel extends WeatherEntity {
  const WeatherModel({
    required super.address,
    required super.timezone,
    required super.description,
    required super.latitude,
    required super.longitude,
    required super.today,
    required super.current,
    required super.hours,
    required super.days,
    required super.alerts,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> daysJson = (json['days'] as List?) ?? [];
    final List<DayModel> days = daysJson
        .map((e) => DayModel.fromJson(e as Map<String, dynamic>))
        .toList();

    final DayModel today =
        days.isNotEmpty ? days.first : DayModel.fromJson(const {});

    final Map<String, dynamic> currentJson =
        (json['currentConditions'] as Map?)?.cast<String, dynamic>() ?? {};

    final HourModel current = HourModel.fromJson(currentJson);

    final List<dynamic> alertsJson = (json['alerts'] as List?) ?? [];
    final List<WeatherAlertModel> alerts = alertsJson
        .map((e) => WeatherAlertModel.fromJson(e as Map<String, dynamic>))
        .toList();

    return WeatherModel(
      address: json['resolvedAddress'] ?? json['address'] ?? '',
      timezone: json['timezone'] ?? '',
      description: json['description'],
      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),
      today: today,
      current: current,
      hours: today.hours,
      days: days,
      alerts: alerts,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'timezone': timezone,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'today': (today as DayModel).toJson(),
      'current': (current as HourModel).toJson(),
      'days': days.map((d) => (d as DayModel).toJson()).toList(),
      'alerts': alerts.map((a) => (a as WeatherAlertModel).toJson()).toList(),
    };
  }
}
