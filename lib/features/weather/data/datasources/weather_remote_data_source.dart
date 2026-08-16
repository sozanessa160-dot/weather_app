import 'package:dio/dio.dart';
import 'package:weather_app/core/config/constants/app_constants.dart';
import 'package:weather_app/core/network/api_client.dart';
import 'package:weather_app/core/network/api_constants.dart';
import 'package:weather_app/core/network/exceptions.dart';
import 'package:weather_app/features/weather/data/models/weather_model.dart';

class WeatherRemoteDataSource {
  final ApiClient apiClient;

  WeatherRemoteDataSource(this.apiClient);

  Future<WeatherModel> getCurrentWeather({required String address}) async {
    try {
      final data = await apiClient.get(
        '${ApiConstants.timeline}/${Uri.encodeComponent(address)}',
        queryParameters: {
          'unitGroup': 'metric',
          'key': AppConstants.apiKey,
        },
      );
      return WeatherModel.fromJson(data as Map<String, dynamic>);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.receiveTimeout) {
        throw NetworkException(details: e.message);
      }
      throw ServerException(
        statusCode: e.response?.statusCode,
        details: e.message,
      );
    } catch (e) {
      throw UnknownException(details: e.toString());
    }
  }
}
