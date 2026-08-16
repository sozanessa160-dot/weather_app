import 'package:weather_app/features/weather/data/models/hour_model.dart';
import 'package:weather_app/features/weather/domain/entities/day_entity.dart';

class DayModel extends DayEntity {
  const DayModel({
    required super.datetime,
    required super.tempmax,
    required super.tempmin,
    required super.temp,
    required super.feelslike,
    required super.humidity,
    required super.windspeed,
    required super.windgust,
    required super.uvindex,
    required super.precipProb,
    required super.precip,
    required super.pressure,
    required super.cloudcover,
    required super.winddir,
    required super.dew,
    required super.visibility,
    required super.sunrise,
    required super.sunset,
    required super.conditions,
    required super.icon,
    required super.hours,
  });

  factory DayModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> hoursJson = (json['hours'] as List?) ?? [];
    return DayModel(
      datetime: json['datetime'] ?? '',
      tempmax: (json['tempmax'] ?? 0).toDouble(),
      tempmin: (json['tempmin'] ?? 0).toDouble(),
      temp: (json['temp'] ?? 0).toDouble(),
      feelslike: (json['feelslike'] ?? 0).toDouble(),
      humidity: (json['humidity'] ?? 0).round(),
      windspeed: (json['windspeed'] ?? 0).toDouble(),
      windgust: (json['windgust'] ?? 0).toDouble(),
      uvindex: (json['uvindex'] ?? 0).round(),
      precipProb: (json['precipprob'] ?? 0).round(),
      precip: (json['precip'] ?? 0).toDouble(),
      pressure: (json['pressure'] ?? 0).toDouble(),
      cloudcover: (json['cloudcover'] ?? 0).round(),
      winddir: (json['winddir'] ?? 0).toDouble(),
      dew: (json['dew'] ?? 0).toDouble(),
      visibility: (json['visibility'] ?? 0).toDouble(),
      sunrise: json['sunrise'] ?? '',
      sunset: json['sunset'] ?? '',
      conditions: json['conditions'] ?? '',
      icon: json['icon'] ?? '',
      hours: hoursJson
          .map((e) => HourModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'datetime': datetime,
      'tempmax': tempmax,
      'tempmin': tempmin,
      'temp': temp,
      'feelslike': feelslike,
      'humidity': humidity,
      'windspeed': windspeed,
      'windgust': windgust,
      'uvindex': uvindex,
      'precipprob': precipProb,
      'precip': precip,
      'pressure': pressure,
      'cloudcover': cloudcover,
      'winddir': winddir,
      'dew': dew,
      'visibility': visibility,
      'sunrise': sunrise,
      'sunset': sunset,
      'conditions': conditions,
      'icon': icon,
      'hours': hours.map((h) => (h as HourModel).toJson()).toList(),
    };
  }
}
