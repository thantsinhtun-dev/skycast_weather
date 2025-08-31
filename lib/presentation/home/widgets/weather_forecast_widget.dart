import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skycast_weather/core/core.dart';
import 'package:skycast_weather/data/datasources/api_const.dart';

import '../../../utils/date_utils.dart';
import '../../../utils/utils.dart';
import '../providers/home_provider.dart';
import '../providers/temperature_unit_provider.dart';

class WeatherForecastWidget extends ConsumerWidget {
  const WeatherForecastWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weather = ref.watch(weatherEntityProvider);
    return Container(
      decoration: BoxDecoration(
        color: context.appColors.cardColor,
        borderRadius: BorderRadius.circular(kMargin16),
      ),
      padding: const EdgeInsets.all(kMargin16),
      margin: const EdgeInsets.all(kMargin16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Today",
                style: context.appFonts.customFont(
                  fontSize: FontSize.s16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () {
                  ref.read(temperatureUnitProvider.notifier).toggleUnit();
                },
                icon: Row(
                  spacing: kMargin4,
                  children: [
                    Text(
                      "°C",
                      style: context.appFonts.customFont(
                        fontSize: FontSize.s14,
                        fontWeight: FontWeight.w500,
                        color: context.appColors.primaryColor,
                      ),
                    ),
                    Image.asset(AppImages.icSwap, width: 16, height: 16),
                    Text(
                      "°F",
                      style: context.appFonts.customFont(
                        fontSize: FontSize.s14,
                        fontWeight: FontWeight.w500,
                        color: context.appColors.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          Row(
            children: [
              Expanded(
                child: Consumer(
                  builder: (context, ref, _) {
                    final tempUnit = ref.watch(temperatureUnitProvider);
                    return Row(
                      spacing: kMargin4,
                      children: [
                        Text(
                          Utils.getTemperatureByUnit(weather.temperature, tempUnit),
                          style: context.appFonts.customFont(
                            fontSize: FontSize.s34,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          tempUnit.symbol,
                          style: context.appFonts.customFont(
                            fontSize: FontSize.s34,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              weather.weatherData.iconCode.isNotEmpty
                  ? Image(
                      image: NetworkImage(
                        ApiConst.getIconPath(weather.weatherData.iconCode),
                      ),
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    )
                  : const SizedBox(),
            ],
          ),
          Text(
            weather.weatherData.description,
            style: context.appFonts.customFont(
              fontSize: FontSize.s14,
              fontWeight: FontWeight.w500,
              color: context.appColors.primaryColor,
            ),
          ),
          const Divider(),
          ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            visualDensity: const VisualDensity(
              horizontal: VisualDensity.minimumDensity,
              vertical: VisualDensity.minimumDensity,
            ),
            leading: const Icon(Icons.calendar_today),
            title: Text(
              DateTimeUtils.getCurrentDateTime(),
              style: context.appFonts.customFont(
                fontSize: FontSize.s14,
                fontWeight: FontWeight.w500,
                color: context.appColors.primaryColor,
              ),
            ),
          ),
          ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            visualDensity: const VisualDensity(
              horizontal: VisualDensity.minimumDensity,
              vertical: VisualDensity.minimumDensity,
            ),
            leading: const Icon(Icons.location_on),
            title: Text(
              weather.cityName,
              style: context.appFonts.customFont(
                fontSize: FontSize.s14,
                fontWeight: FontWeight.w500,
                color: context.appColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
