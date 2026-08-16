import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:weather_app/core/utils/weather_theme.dart';
import 'package:weather_app/features/weather/presentation/cubits/weather_cubit.dart';
import 'package:weather_app/features/weather/presentation/cubits/weather_state.dart';
import 'package:weather_app/features/weather/presentation/widgets/no_weather_body.dart';
import 'package:weather_app/features/weather/presentation/widgets/weather_info_body.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Timer? _autoRefreshTimer;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<WeatherCubit>();
    if (cubit.state.status == WeatherStatus.initial) {
      cubit.getWeatherByLocation(prompt: false);
    }
    _syncAutoRefresh();
  }

  void _syncAutoRefresh() {
    _autoRefreshTimer?.cancel();
    final cubit = context.read<WeatherCubit>();
    if (cubit.state.autoRefresh) {
      _autoRefreshTimer = Timer.periodic(
        const Duration(minutes: 30),
        (_) => cubit.refreshWeather(),
      );
    }
  }

  @override
  void dispose() {
    _autoRefreshTimer?.cancel();
    super.dispose();
  }

  Future<void> _share(WeatherState state) async {
    final weather = state.weather;
    if (weather == null) return;
    final text =
        'share.weatherNow'.tr(namedArgs: {'city': weather.address}) +
            '\n${weather.today.conditions}\n' +
            'share.temperature'.tr(
                namedArgs: {'temp': weather.current.temp.round().toString()}) +
            '\n' +
            'share.high'.tr(
                namedArgs: {'temp': weather.today.tempmax.round().toString()}) +
            ' | ' +
            'share.low'.tr(
                namedArgs: {'temp': weather.today.tempmin.round().toString()}) +
            '\n' +
            'share.humidity'.tr(
                namedArgs: {'value': weather.today.humidity.toString()});
    await Share.share(text);
  }

  void _openSettings() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final sheetCubit = context.read<WeatherCubit>();
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        'settings.title'.tr(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _SettingRow(
                      icon: Icons.thermostat,
                      label: 'settings.tempUnit'.tr(),
                      trailing: SegmentedButton<bool>(
                        segments: const [
                          ButtonSegment(value: true, label: Text('°C')),
                          ButtonSegment(value: false, label: Text('°F')),
                        ],
                        selected: {sheetCubit.state.isCelsius},
                        onSelectionChanged: (selection) {
                          sheetCubit.toggleUnit();
                          setSheetState(() {});
                        },
                        style: SegmentedButton.styleFrom(
                          foregroundColor: Colors.white,
                          selectedForegroundColor: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _SettingRow(
                      icon: Icons.air,
                      label: 'settings.windUnit'.tr(),
                      trailing: SegmentedButton<bool>(
                        segments: const [
                          ButtonSegment(value: true, label: Text('km/h')),
                          ButtonSegment(value: false, label: Text('mph')),
                        ],
                        selected: {sheetCubit.state.isKmh},
                        onSelectionChanged: (selection) {
                          sheetCubit.toggleWindUnit();
                          setSheetState(() {});
                        },
                        style: SegmentedButton.styleFrom(
                          foregroundColor: Colors.white,
                          selectedForegroundColor: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _SettingRow(
                      icon: Icons.refresh,
                      label: 'settings.autoRefresh'.tr(),
                      trailing: Switch(
                        value: sheetCubit.state.autoRefresh,
                        onChanged: (value) {
                          sheetCubit.setAutoRefresh(value);
                          setSheetState(() {});
                          _syncAutoRefresh();
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    _SettingRow(
                      icon: Icons.language,
                      label: 'settings.language'.tr(),
                      trailing: SegmentedButton<String>(
                        segments: const [
                          ButtonSegment(value: 'ar', label: Text('العربية')),
                          ButtonSegment(value: 'en', label: Text('English')),
                        ],
                        selected: {context.locale.languageCode},
                        onSelectionChanged: (selection) {
                          context.setLocale(Locale(selection.first));
                          setSheetState(() {});
                        },
                        style: SegmentedButton.styleFrom(
                          foregroundColor: Colors.white,
                          selectedForegroundColor: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<WeatherCubit>().state;
    final cubit = context.read<WeatherCubit>();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          'app.title'.tr(),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: 'home.my_location'.tr(),
            icon: const Icon(Icons.my_location),
            onPressed: () => cubit.getWeatherByLocation(),
          ),
          IconButton(
            tooltip: 'home.share'.tr(),
            icon: const Icon(Icons.share),
            onPressed: state.weather == null ? null : () => _share(state),
          ),
          IconButton(
            tooltip: 'home.settings'.tr(),
            icon: const Icon(Icons.settings),
            onPressed: _openSettings,
          ),
          IconButton(
            tooltip: 'home.search'.tr(),
            onPressed: () {
              context.go('/search');
            },
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: BlocBuilder<WeatherCubit, WeatherState>(
        builder: (context, state) {
          switch (state.status) {
            case WeatherStatus.initial:
              return const NoWeatherBody();
            case WeatherStatus.loading:
              return _LoadingBody(
                condition: state.weather?.current.icon,
              );
            case WeatherStatus.success:
              return const WeatherInfoBody();
            case WeatherStatus.failure:
              return _ErrorBody(
                errorKey: state.errorKey,
                condition: state.weather?.current.icon,
              );
          }
        },
      ),
    );
  }
}

class _SettingRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget trailing;

  const _SettingRow({
    required this.icon,
    required this.label,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 15),
          ),
        ),
        trailing,
      ],
    );
  }
}

class _LoadingBody extends StatelessWidget {
  final String? condition;

  const _LoadingBody({this.condition});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: WeatherTheme.gradient(condition, null),
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: Colors.white),
            const SizedBox(height: 20),
            Text(
              'loading.weather'.tr(),
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorBody extends StatelessWidget {
  final String? errorKey;
  final String? condition;

  const _ErrorBody({required this.errorKey, this.condition});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: WeatherTheme.gradient(condition, null),
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off, color: Colors.white70, size: 72),
              const SizedBox(height: 16),
              Text(
                'error.title'.tr(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                (errorKey ?? 'error.general').tr(),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 15),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () => context.go('/search'),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF536976),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 14),
                ),
                icon: const Icon(Icons.search),
                label: Text('error.tryAgain'.tr()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
