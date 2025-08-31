import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skycast_weather/core/app_colors.dart';
import 'package:skycast_weather/core/app_fonts.dart';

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
      ref.read(homeProvider.notifier).fetchWeatherByCity("Yangon");
    });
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
            onPressed: () {},
            icon: Icon(Icons.search_rounded, color: context.appColors.primaryColor),
          ),
        ],
      ),
      body: homeState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  WeatherForecastWidget(),
                  HourlyForecastWidget(),
                  TodayHighlightWidget(),
                ],
              ),
            ),
    );
  }
}
