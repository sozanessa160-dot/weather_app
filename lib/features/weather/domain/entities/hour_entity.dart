class HourEntity {
  final String datetime;
  final double temp;
  final double feelslike;
  final int humidity;
  final double windspeed;
  final int uvindex;
  final int precipProb;
  final String conditions;
  final String icon;

  const HourEntity({
    required this.datetime,
    required this.temp,
    required this.feelslike,
    required this.humidity,
    required this.windspeed,
    required this.uvindex,
    required this.precipProb,
    required this.conditions,
    required this.icon,
  });
}
