import 'package:equatable/equatable.dart';
import 'package:weather_app/features/weather/domain/entities/weather_entity.dart';

enum WeatherStatus { initial, loading, success, failure }

class WeatherState extends Equatable {
  final WeatherStatus status;
  final WeatherEntity? weather;
  final String? errorKey;
  final bool isCelsius;
  final bool isKmh;
  final bool autoRefresh;
  final List<String> recentSearches;
  final List<String> favoriteCities;

  const WeatherState({
    this.status = WeatherStatus.initial,
    this.weather,
    this.errorKey,
    this.isCelsius = true,
    this.isKmh = true,
    this.autoRefresh = true,
    this.recentSearches = const [],
    this.favoriteCities = const [],
  });

  static const Object _unset = Object();

  WeatherState copyWith({
    WeatherStatus? status,
    WeatherEntity? weather,
    Object? errorKey = _unset,
    bool? isCelsius,
    bool? isKmh,
    bool? autoRefresh,
    List<String>? recentSearches,
    List<String>? favoriteCities,
  }) {
    return WeatherState(
      status: status ?? this.status,
      weather: weather ?? this.weather,
      errorKey: identical(errorKey, _unset)
          ? this.errorKey
          : errorKey as String?,
      isCelsius: isCelsius ?? this.isCelsius,
      isKmh: isKmh ?? this.isKmh,
      autoRefresh: autoRefresh ?? this.autoRefresh,
      recentSearches: recentSearches ?? this.recentSearches,
      favoriteCities: favoriteCities ?? this.favoriteCities,
    );
  }

  @override
  List<Object?> get props => [
        status,
        weather,
        errorKey,
        isCelsius,
        isKmh,
        autoRefresh,
        recentSearches,
        favoriteCities,
      ];
}
