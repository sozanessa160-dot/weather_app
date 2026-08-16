import 'package:weather_app/features/weather/domain/entities/weather_entity.dart';
import 'package:weather_app/features/weather/domain/repositories/weather_repository.dart';

class GetWeatherUsecase {
  final WeatherRepository repository;

  GetWeatherUsecase(this.repository);

  Future<WeatherEntity> call({required String address}) {
    return repository.getCurrentWeather(address: address);
  }
}
