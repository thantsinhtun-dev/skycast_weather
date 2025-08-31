import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skycast_weather/core/app_colors.dart';
import 'package:skycast_weather/core/app_dimens.dart';
import 'package:skycast_weather/core/app_fonts.dart';

import '../../../enums/weather_data_type.dart';
import '../providers/home_provider.dart';

class TodayHighlightWidget extends ConsumerWidget {
  const TodayHighlightWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weather = ref.watch(weatherEntityProvider);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: kMargin16, vertical: kMargin12),
      margin: const EdgeInsets.all(kMargin16),
      decoration: BoxDecoration(
        color: context.appColors.whiteColor,
        borderRadius: BorderRadius.circular(kMargin12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: kMargin16,
        children: [
          Text(
            "Today Highlights",
            style: context.appFonts.customFont(
              fontSize: FontSize.s16,
              fontWeight: FontWeight.w600,
            ),
          ),
          Row(
            spacing: kMargin16,
            children: [
              HighLightListTile(type: WeatherDataType.humidity, value: weather.humidity),
              HighLightListTile(type: WeatherDataType.pressure, value: weather.pressure),
            ],
          ),
          Row(
            spacing: kMargin16,
            children: [
              HighLightListTile(
                type: WeatherDataType.visibility,
                value: weather.visibility,
              ),
              HighLightListTile(type: WeatherDataType.feelsLike, value: weather.feelLike),
            ],
          ),
        ],
      ),
    );
  }
}

class HighLightListTile extends StatelessWidget {
  const HighLightListTile({super.key, required this.type, required this.value});

  final WeatherDataType type;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: kMargin16, vertical: kMargin16),
        decoration: BoxDecoration(
          color: context.appColors.grayColor,
          borderRadius: BorderRadius.circular(kMargin12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: kMargin6,
          children: [
            Text(type.title),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(type.icon, width: 24, height: 24),
                Row(
                  children: [
                    Text(
                      value,
                      style: context.appFonts.customFont(
                        fontWeight: FontWeight.w500,
                        fontSize: FontSize.s16,
                      ),
                    ),
                    Text(
                      type.unit,
                      style: context.appFonts.customFont(
                        fontWeight: FontWeight.w600,
                        fontSize: FontSize.s10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
