import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skycast_weather/core/app_colors.dart';
import 'package:skycast_weather/core/app_fonts.dart';
import 'package:skycast_weather/data/datasources/api_const.dart';
import 'package:skycast_weather/domain/entities/weather_entity/weather_entity.dart';
import 'package:skycast_weather/presentation/home/providers/forecast_date_provider.dart';

import '../../../core/app_dimens.dart';
import '../../../core/app_images.dart';
import '../../../utils/date_utils.dart';
import '../../../utils/utils.dart';
import '../providers/temperature_unit_provider.dart';

class HourlyForecastWidget extends ConsumerWidget {
  const HourlyForecastWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final forecastWeathers = ref.watch(filterForecastWeathersProvider);
    final forecastDate = ref.watch(forecastDateProvider);

    return Column(
      children: [
        SizedBox(
          height: kMargin20,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: kMargin16),
            scrollDirection: Axis.horizontal,
            itemCount: forecastDate.forecastDates.length,
            itemBuilder: (context, index) {
              final foreCastDate = forecastDate.forecastDates[index];
              final isSelected = foreCastDate == forecastDate.selectedForecastDate;
              return GestureDetector(
                onTap: () {
                  ref
                      .read(forecastDateProvider.notifier)
                      .onChangeSelectedDate(foreCastDate);
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: kMargin4),
                  child: Text(
                    DateTimeUtils.getRelativeDay(foreCastDate.dateDesc),
                    style: context.appFonts.customFont(
                      fontSize: FontSize.s14,
                      fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
                      color: isSelected
                          ? context.appColors.primaryColor
                          : context.appColors.blackColor,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: kMargin16),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: forecastWeathers.length,
            padding: const EdgeInsets.symmetric(horizontal: kMargin16),
            itemBuilder: (context, index) {
              final weather = forecastWeathers[index];
              return HourlyForecastListTile(weather: weather);
            },
          ),
        ),
      ],
    );
  }
}

class HourlyForecastListTile extends StatelessWidget {
  const HourlyForecastListTile({super.key, required this.weather});

  final WeatherEntity weather;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      margin: const EdgeInsets.only(right: kMargin12),
      padding: const EdgeInsets.symmetric(horizontal: kMargin12, vertical: kMargin12),
      decoration: BoxDecoration(
        color: context.appColors.whiteColor,
        borderRadius: BorderRadius.circular(kMargin8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: kMargin6,
        children: [
          Container(
            alignment: Alignment.centerRight,
            child: Image.network(
              ApiConst.getIconPath(weather.weatherData.iconCode),
              width: kMargin48,
              height: kMargin48,
              errorBuilder: (_, __, ___) {
                return const Icon(Icons.error, size: kMargin48);
              },
            ),
          ),
          Text(
            DateTimeUtils.getTimeDesc(weather.dateTime),
            style: context.appFonts.customFont(fontSize: FontSize.s12),
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  "${weather.windSpeed} km/h",
                  style: context.appFonts.customFont(fontSize: FontSize.s12),
                ),
              ),
              RotationTransition(
                turns: AlwaysStoppedAnimation(weather.windDegree / 360),
                child: Image.asset(AppImages.icArrow, height: 16, width: 16),
              ),
            ],
          ),
          Consumer(
            builder: (context, ref, _) {
              final tempUnit = ref.watch(temperatureUnitProvider);
              return Row(
                spacing: kMargin4,
                children: [
                  Text(
                    Utils.getTemperatureByUnit(weather.temperature, tempUnit),
                    style: context.appFonts.customFont(
                      fontSize: FontSize.s18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    tempUnit.symbol,
                    style: context.appFonts.customFont(
                      fontSize: FontSize.s18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
