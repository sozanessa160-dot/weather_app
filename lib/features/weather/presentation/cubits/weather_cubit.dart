import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/core/config/constants/app_constants.dart';
import 'package:weather_app/core/network/exceptions.dart';
import 'package:weather_app/core/storage/local_storage.dart';
import 'package:weather_app/features/weather/domain/usecases/get_weather.dart';
import 'package:weather_app/features/weather/presentation/cubits/weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  final GetWeatherUsecase getWeatherUsecase;

  WeatherCubit(this.getWeatherUsecase) : super(const WeatherState());

  Future<void> loadSettings() async {
    await LocalStorage.init();
    final isCelsius =
        LocalStorage.getBool(AppConstants.storageKeyCelsius) ?? true;
    final isKmh = LocalStorage.getBool(AppConstants.storageKeyKmh) ?? true;
    final autoRefresh =
        LocalStorage.getBool(AppConstants.storageKeyAutoRefresh) ?? true;
    final recentSearches = LocalStorage.getStringList(
          AppConstants.storageKeyRecent,
        ) ??
        const <String>[];
    final favoriteCities = LocalStorage.getStringList(
          AppConstants.storageKeyFavorites,
        ) ??
        const <String>[];

    emit(state.copyWith(
      isCelsius: isCelsius,
      isKmh: isKmh,
      autoRefresh: autoRefresh,
      recentSearches: recentSearches.take(8).toList(),
      favoriteCities: favoriteCities.take(20).toList(),
    ));
  }

  Future<void> getWeather({
    required String address,
    bool saveToRecent = true,
  }) async {
    emit(state.copyWith(status: WeatherStatus.loading));
    try {
      final weather = await getWeatherUsecase(address: address);
      List<String> recentSearches = state.recentSearches;
      if (saveToRecent) {
        recentSearches = _withRecent(recentSearches, address);
        await LocalStorage.setStringList(
          AppConstants.storageKeyRecent,
          recentSearches,
        );
      }
      emit(state.copyWith(
        status: WeatherStatus.success,
        weather: weather,
        errorKey: null,
        recentSearches: recentSearches,
      ));
    } on ApiException catch (e) {
      emit(state.copyWith(status: WeatherStatus.failure, errorKey: e.messageKey));
    } catch (_) {
      emit(state.copyWith(
        status: WeatherStatus.failure,
        errorKey: 'error.general',
      ));
    }
  }

  Future<void> refreshWeather() async {
    final address = state.weather?.address;
    if (address == null) return;
    try {
      final weather = await getWeatherUsecase(address: address);
      emit(state.copyWith(status: WeatherStatus.success, weather: weather));
    } catch (_) {
      // تجاهل أخطاء التحديث التلقائي
    }
  }

  Future<void> getWeatherByLocation({bool prompt = true}) async {
    try {
      final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw const ApiException('error.locationDisabled');
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        if (!prompt) return;
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied) {
        throw const ApiException('error.locationDenied');
      }
      if (permission == LocationPermission.deniedForever) {
        throw const ApiException('error.locationDeniedForever');
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      final coords =
          '${position.latitude.toStringAsFixed(4)},${position.longitude.toStringAsFixed(4)}';
      await getWeather(address: coords, saveToRecent: false);
    } on ApiException catch (e) {
      emit(state.copyWith(status: WeatherStatus.failure, errorKey: e.messageKey));
    } catch (_) {
      emit(state.copyWith(
        status: WeatherStatus.failure,
        errorKey: 'error.general',
      ));
    }
  }

  Future<void> toggleUnit() async {
    final isCelsius = !state.isCelsius;
    await LocalStorage.setBool(AppConstants.storageKeyCelsius, isCelsius);
    emit(state.copyWith(isCelsius: isCelsius));
  }

  Future<void> toggleWindUnit() async {
    final isKmh = !state.isKmh;
    await LocalStorage.setBool(AppConstants.storageKeyKmh, isKmh);
    emit(state.copyWith(isKmh: isKmh));
  }

  Future<void> setAutoRefresh(bool value) async {
    await LocalStorage.setBool(AppConstants.storageKeyAutoRefresh, value);
    emit(state.copyWith(autoRefresh: value));
  }

  bool isFavorite(String city) {
    final lower = city.trim().toLowerCase();
    return state.favoriteCities.any((c) => c.toLowerCase() == lower);
  }

  Future<void> toggleFavorite(String city) async {
    final favorites = List<String>.of(state.favoriteCities);
    final lower = city.trim().toLowerCase();
    final index =
        favorites.indexWhere((c) => c.toLowerCase() == lower);
    if (index >= 0) {
      favorites.removeAt(index);
    } else {
      favorites.insert(0, city.trim());
    }
    if (favorites.length > 20) {
      favorites.removeRange(20, favorites.length);
    }
    await LocalStorage.setStringList(
      AppConstants.storageKeyFavorites,
      favorites,
    );
    emit(state.copyWith(favoriteCities: favorites));
  }

  List<String> _withRecent(List<String> current, String address) {
    final normalized = address.trim();
    final recents = List<String>.of(current);
    recents.removeWhere((e) => e.toLowerCase() == normalized.toLowerCase());
    recents.insert(0, normalized);
    if (recents.length > 8) {
      recents.removeRange(8, recents.length);
    }
    return recents;
  }
}
