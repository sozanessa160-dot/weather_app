import 'package:device_preview/device_preview.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/core/config/theme/app_theme.dart';
import 'package:weather_app/core/network/api_client.dart';
import 'package:weather_app/core/router/app_router.dart';
import 'package:weather_app/core/utils/weather_theme.dart';
import 'package:weather_app/features/weather/data/datasources/weather_remote_data_source.dart';
import 'package:weather_app/features/weather/data/repositories/weather_repository_impl.dart';
import 'package:weather_app/features/weather/domain/usecases/get_weather.dart';
import 'package:weather_app/features/weather/presentation/cubits/weather_cubit.dart';
import 'package:weather_app/features/weather/presentation/cubits/weather_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final cubit = WeatherCubit(
    GetWeatherUsecase(
      WeatherRepositoryImpl(
        WeatherRemoteDataSource(ApiClient()),
      ),
    ),
  );
  await cubit.loadSettings();

  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => EasyLocalization(
        supportedLocales: const [Locale('ar'), Locale('en')],
        path: 'assets/translations',
        fallbackLocale: const Locale('ar'),
        startLocale: const Locale('ar'),
        saveLocale: true,
        child: WeatherApp(cubit: cubit),
      ),
    ),
  );
}

class WeatherApp extends StatelessWidget {
  final WeatherCubit cubit;

  const WeatherApp({Key? key, required this.cubit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<WeatherCubit>(
      create: (context) => cubit,
      child: BlocBuilder<WeatherCubit, WeatherState>(
        builder: (context, state) {
          final seed = WeatherTheme.seedColor(
            state.weather?.current.icon,
            state.weather?.today.conditions,
          );

          final app = MaterialApp.router(
            routerConfig: AppRouter.router,
            debugShowCheckedModeBanner: false,
            title: 'Weather App',
            theme: buildAppTheme(seed),
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
          );

          return app;
        },
      ),
    );
  }
}
