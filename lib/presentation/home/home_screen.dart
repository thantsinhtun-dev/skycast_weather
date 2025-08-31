import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:skycast_weather/core/app_colors.dart';
import 'package:skycast_weather/core/app_fonts.dart';
import 'package:skycast_weather/domain/entities/city_entity/city_entity.dart';

import '../../routes/app_route.dart';
import '../../utils/location_service.dart';
import '../shared/widgets/error_state_widget.dart';
import 'providers/home_provider.dart';
import 'widgets/hourly_forecast_widget.dart';
import 'widgets/today_highlight_widget.dart';
import 'widgets/weather_forecast_widget.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      checkLocationPermission();
    });
  }

  void checkLocationPermission() async {
    try {
      final result = await LocationService().determinePosition();
      ref
          .read(homeProvider.notifier)
          .fetchWeatherByLocation(result.latitude, result.longitude);
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString(), toastLength: Toast.LENGTH_LONG);
      debugPrint(e.toString());
      ref.read(homeProvider.notifier).fetchWeatherByCity("Yangon");
    }
  }

  @override
  Widget build(BuildContext context) {
    final homeState = ref.watch(homeProvider);
    return Scaffold(
      backgroundColor: context.appColors.grayColor,
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          "Skycast Weather",
          style: context.appFonts.customFont(
            fontSize: FontSize.s16,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () async {
              final result = await context.pushNamed(Routes.citySelection.name);
              if (result != null && result is CityEntity) {
                ref
                    .read(homeProvider.notifier)
                    .fetchWeatherByLocation(result.lat, result.long);
              }
            },
            icon: Icon(Icons.search_rounded, color: context.appColors.primaryColor),
          ),
        ],
      ),
      body: switch (homeState.status) {
        HomeStatus.initial => const SizedBox.shrink(),
        HomeStatus.loading => const Center(child: CircularProgressIndicator()),
        HomeStatus.loaded => const SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                WeatherForecastWidget(),
                HourlyForecastWidget(),
                TodayHighlightWidget(),
              ],
            ),
          ),
        ),
        HomeStatus.error => ErrorStateWidget(
          homeState.errorMessage,
          onTryAgain: () {
            checkLocationPermission();
          },
        ),
      },
    );
  }
}
