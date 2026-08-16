import 'package:go_router/go_router.dart';
import 'package:weather_app/features/weather/domain/entities/day_entity.dart';
import 'package:weather_app/features/weather/presentation/screens/day_details_screen.dart';
import 'package:weather_app/features/weather/presentation/screens/home_screen.dart';
import 'package:weather_app/features/weather/presentation/screens/search_screen.dart';
import 'package:weather_app/features/weather/presentation/screens/splash_screen.dart';
import 'package:weather_app/features/weather/presentation/screens/weekly_forecast_screen.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/search',
        builder: (context, state) => const SearchScreen(),
      ),
      GoRoute(
        path: '/day-details',
        builder: (_, state) {
          final extra = state.extra as Map<String, dynamic>;
          return DayDetailsScreen(
            day: extra['day'] as DayEntity,
            isCelsius: extra['isCelsius'] as bool,
          );
        },
      ),
      GoRoute(
        path: '/weekly',
        builder: (_, state) {
          final extra = state.extra as Map<String, dynamic>;
          return WeeklyForecastScreen(
            days: (extra['days'] as List<DayEntity>).cast<DayEntity>(),
            isCelsius: extra['isCelsius'] as bool,
          );
        },
      ),
    ],
  );
}
