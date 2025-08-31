import 'package:flutter/material.dart';
import 'package:skycast_weather/core/core.dart';

class NoInternetConnectionWidget extends StatelessWidget {
  const NoInternetConnectionWidget({super.key, required this.onTryAgain});
  final Function onTryAgain;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: kMargin48, vertical: kMargin48),
        child: Center(
          child: Column(
            spacing: kMargin6,
            children: [
              Image.asset(AppImages.icWireless, height: 120),
              Text(
                'No Internet Connection!',
                style: context.appFonts.customFont(
                  fontWeight: FontWeight.w500,
                  fontSize: FontSize.s16,
                ),
              ),
              Text(
                'Please check your internet connection and try again.',
                textAlign: TextAlign.center,
                style: context.appFonts.customFont(
                  fontWeight: FontWeight.w400,
                  fontSize: FontSize.s14,
                ),
              ),
              MaterialButton(
                onPressed: () {
                  onTryAgain();
                },
                color: context.appColors.blueColor,
                splashColor: context.appColors.primaryColor.withValues(alpha: 0.5),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                child: Text(
                  "Try Again",
                  style: context.appFonts.customFont(
                    fontSize: FontSize.s14,
                    color: context.appColors.whiteColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
