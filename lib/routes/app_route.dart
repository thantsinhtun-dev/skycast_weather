import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:skycast_weather/presentation/home/home_screen.dart';
import 'package:skycast_weather/presentation/search_city/search_city_screen.dart';

enum Routes { home, citySelection }

final GlobalKey<NavigatorState> navigatorKey = GlobalKey(debugLabel: 'Main Navigator');

final goRouter = GoRouter(
  initialLocation: '/',
  navigatorKey: navigatorKey,
  routes: [
    GoRoute(
      path: '/',
      name: Routes.home.name,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/city-selection',
      name: Routes.citySelection.name,
      builder: (context, state) => const SearchCityScreen(),
    ),
  ],
);
