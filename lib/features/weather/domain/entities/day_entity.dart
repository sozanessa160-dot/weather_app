import 'package:weather_app/features/weather/domain/entities/hour_entity.dart';

class DayEntity {
  final String datetime;
  final double tempmax;
  final double tempmin;
  final double temp;
  final double feelslike;
  final int humidity;
  final double windspeed;
  final double windgust;
  final int uvindex;
  final int precipProb;
  final double precip;
  final double pressure;
  final int cloudcover;
  final double winddir;
  final double dew;
  final double visibility;
  final String sunrise;
  final String sunset;
  final String conditions;
  final String icon;
  final List<HourEntity> hours;

  const DayEntity({
    required this.datetime,
    required this.tempmax,
    required this.tempmin,
    required this.temp,
    required this.feelslike,
    required this.humidity,
    required this.windspeed,
    required this.windgust,
    required this.uvindex,
    required this.precipProb,
    required this.precip,
    required this.pressure,
    required this.cloudcover,
    required this.winddir,
    required this.dew,
    required this.visibility,
    required this.sunrise,
    required this.sunset,
    required this.conditions,
    required this.icon,
    required this.hours,
  });
}
