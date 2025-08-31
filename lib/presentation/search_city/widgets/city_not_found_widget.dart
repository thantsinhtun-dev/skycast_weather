import 'package:flutter/material.dart';
import 'package:skycast_weather/core/core.dart';

class CityNotFound extends StatelessWidget {
  const CityNotFound({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Image.asset(AppImages.icCityNotFound),
          Text(
            "City Not Found, Please try different city name",
            style: context.appFonts.customFont(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
