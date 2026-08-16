class WeatherAlertEntity {
  final String event;
  final String headline;
  final String severity;

  const WeatherAlertEntity({
    required this.event,
    required this.headline,
    required this.severity,
  });
}
