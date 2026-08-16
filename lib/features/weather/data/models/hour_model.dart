import 'package:weather_app/features/weather/domain/entities/hour_entity.dart';

class HourModel extends HourEntity {
  const HourModel({
    required super.datetime,
    required super.temp,
    required super.feelslike,
    required super.humidity,
    required super.windspeed,
    required super.uvindex,
    required super.precipProb,
    required super.conditions,
    required super.icon,
  });

  factory HourModel.fromJson(Map<String, dynamic> json) {
    return HourModel(
      datetime: json['datetime'] ?? '',
      temp: (json['temp'] ?? 0).toDouble(),
      feelslike: (json['feelslike'] ?? 0).toDouble(),
      humidity: (json['humidity'] ?? 0).round(),
      windspeed: (json['windspeed'] ?? 0).toDouble(),
      uvindex: (json['uvindex'] ?? 0).round(),
      precipProb: (json['precipprob'] ?? 0).round(),
      conditions: json['conditions'] ?? '',
      icon: json['icon'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'datetime': datetime,
      'temp': temp,
      'feelslike': feelslike,
      'humidity': humidity,
      'windspeed': windspeed,
      'uvindex': uvindex,
      'precipprob': precipProb,
      'conditions': conditions,
      'icon': icon,
    };
  }
}
