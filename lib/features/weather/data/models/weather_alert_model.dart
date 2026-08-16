import 'package:weather_app/features/weather/domain/entities/weather_alert_entity.dart';

class WeatherAlertModel extends WeatherAlertEntity {
  const WeatherAlertModel({
    required super.event,
    required super.headline,
    required super.severity,
  });

  factory WeatherAlertModel.fromJson(Map<String, dynamic> json) {
    return WeatherAlertModel(
      event: json['event'] ?? '',
      headline: json['headline'] ?? json['description'] ?? '',
      severity: json['severity'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'event': event,
      'headline': headline,
      'severity': severity,
    };
  }
}
