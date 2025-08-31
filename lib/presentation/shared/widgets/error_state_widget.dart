import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:skycast_weather/core/app_colors.dart';
import 'package:skycast_weather/core/app_dimens.dart';
import 'package:skycast_weather/core/app_fonts.dart';
import 'package:skycast_weather/core/app_images.dart';
import 'package:skycast_weather/presentation/shared/widgets/no_internet_connection_widget.dart';

class ErrorStateWidget extends StatelessWidget {
  const ErrorStateWidget(this.message, {super.key, required this.onTryAgain});

  final String message;
  final Function onTryAgain;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Connectivity().checkConnectivity(),
      builder: (context, asyncSnapshot) {
        var hasConnection = asyncSnapshot.data?.every((result) {
          if (result == ConnectivityResult.mobile || result == ConnectivityResult.wifi) {
            return true;
          } else {
            return false;
          }
        });
        if (hasConnection == false) {
          return NoInternetConnectionWidget(onTryAgain: onTryAgain);
        }
        return Center(
          child: Column(
            spacing: kMargin4,
            children: [
              Image.asset(AppImages.icErrorState, height: 200),
              Text(
                "Error",
                textAlign: TextAlign.center,
                style: context.appFonts.customFont(
                  fontWeight: FontWeight.w500,
                  fontSize: FontSize.s16,
                ),
              ),
              Text(
                message.isNotEmpty ? message : "Something went wrong",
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
        );
      },
    );
  }
}
