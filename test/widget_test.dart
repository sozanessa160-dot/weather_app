import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/core/network/api_client.dart';
import 'package:weather_app/features/weather/data/datasources/weather_remote_data_source.dart';
import 'package:weather_app/features/weather/data/repositories/weather_repository_impl.dart';
import 'package:weather_app/features/weather/domain/usecases/get_weather.dart';
import 'package:weather_app/features/weather/presentation/cubits/weather_cubit.dart';
import 'package:weather_app/features/weather/presentation/screens/splash_screen.dart';
import 'package:weather_app/main.dart';

class _PreloadedAssetLoader extends AssetLoader {
  final Map<String, Map<String, dynamic>> data;

  _PreloadedAssetLoader(this.data);

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async =>
      data[locale.languageCode];
}

void main() {
  testWidgets('App renders splash screen on startup', (tester) async {
    SharedPreferences.setMockInitialValues({});

    final arJson = json.decode(
      File('assets/translations/ar.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final enJson = json.decode(
      File('assets/translations/en.json').readAsStringSync(),
    ) as Map<String, dynamic>;

    final cubit = WeatherCubit(
      GetWeatherUsecase(
        WeatherRepositoryImpl(
          WeatherRemoteDataSource(ApiClient()),
        ),
      ),
    );
    await cubit.loadSettings();

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('ar'), Locale('en')],
        path: 'assets/translations',
        fallbackLocale: const Locale('ar'),
        startLocale: const Locale('ar'),
        assetLoader: _PreloadedAssetLoader({'ar': arJson, 'en': enJson}),
        child: WeatherApp(cubit: cubit),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text('Weather App'), findsOneWidget);
    expect(find.text('طقس دقيق، توقعات ذكية'), findsOneWidget);
    expect(find.textContaining('app_title'), findsNothing);
    expect(find.textContaining('splash_subtitle'), findsNothing);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
