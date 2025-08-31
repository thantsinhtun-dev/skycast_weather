import 'package:flutter/material.dart';

// Primary Colors
const Color primaryColor = Color(0xFFA743C9); // Light Green
const Color primaryDarkColor = Color(0xFFA743C9); // Darker Green
const Color primaryLightColor = Color(0xFFA743C9); // Lighter Green

// Secondary Colors
const Color secondaryColor = Color(0xFF4DD0E1); // Light Blue
const Color secondaryDarkColor = Color(0xFF0097A7); // Dark Blue
const Color secondaryLightColor = Color(0xFFB2EBF2); // Lighter Blue

// Background Colors
const Color backgroundLight = Color(0xFFf5f5f5);
const Color backgroundDark = Color(0xFF121212);

// Card Colors
const Color cardLight = Colors.white;
const Color cardDark = Color(0xFF2F2F34);
const Color cardBtnColor = Color(0xFFD9D9D9);

// Text Colors
const Color textPrimaryLight = Color(0xFF333333);
const Color textPrimaryDark = Color(0xFFCECED1);
const Color textSecondaryLight = Color(0xFF646464);
const Color textSecondaryDark = Color(0xFF898989);
const Color txtPrimaryColor = Color(0xFFC606D5);


// Accent Colors
const Color accentColor = Color(0xFF4DD0E1);
const Color accentDarkColor = Color(0xFF0097A7);

// Additional Colors
const Color successColor = Color(0xFF4CAF50); // Green
const Color errorColor = Color(0xFFF44336); // Red
const Color warningColor = Color(0xFFFFC107); // Yellow
const Color infoColor = Color(0xFF2196F3); // Blue
const Color inactiveBgColor = Color(0xFFD9D9D9);
const Color textInfoColor = Color(0xFFFF5B54);

// Divider Colors
const Color dividerLight = Color(0x1C000000);
const Color dividerDark = Color(0x1CFFFFFF);

// Disabled Colors
const Color disabledLight = Color(0xFFBDBDBD);
const Color disabledDark = Color(0xFF616161);

// Highlight Colors
const Color highlightLight = Color(0x66CCCCCC);
const Color highlightDark = Color(0x66FFFFFF);

// Hover Colors
const Color hoverLight = Color(0x33CCCCCC);
const Color hoverDark = Color(0x33FFFFFF);

// Scaffold Background Colors
const Color scaffoldBackgroundLight = Colors.white;
const Color scaffoldBackgroundDark = Color(0xFF121212);

// Shadow Colors
const Color shadowLight = Colors.black26;
const Color shadowDark = Colors.black87;

// Splash Colors
const Color splashLight = Color(0x66CCCCCC);
const Color splashDark = Color(0x66FFFFFF);

// Unselected Widget Colors
const Color unselectedWidgetLight = Color(0xFFEEDDF6);
const Color unselectedWidgetDark = Color(0xFF616161);

const Color whiteColor = Color(0xFFFFFFFF);
const Color blackColor = Color(0xFF000000);
const Color redColor = Color(0xFFFF205E);
const Color transparentColor = Colors.transparent;
const List<Color> primaryGradientColor = [Color(0xff99fe3f97), Color(0xff99fe5956)];

const MaterialColor grayColor = MaterialColor(0xffD9D9D9, <int, Color>{
  100: Color(0xFF969696),
  200: Color(0xFFf5f5f5),
  300: Color(0xFFc8c8c8),
  400: Color(0xFFB4B4B4),
  500: Color(0xFFdcdcdc),
});

const MaterialColor yellowColor = MaterialColor(0xfffffa37, <int, Color>{
  100: Color(0xFFfffa37),
  200: Color(0xFFf0cd08),
  300: Color(0xFFFFF34D),
  400: Color(0xFFffdd00),
});

const MaterialColor blueColor = MaterialColor(0xff169AFF, <int, Color>{
  100: Color(0xFF1FC8F8),
  200: Color(0xFF4998F7),
  300: Color(0xFF32A0FF),
});

class AppColors {
  final Color primaryColor;
  final Color secondaryColor;
  final Color backgroundColor;
  final Color cardColor;
 final Color cardDark;
 final Color cardBtnColor;
  final Color textPrimaryColor;
  final Color textSecondaryColor;
  final Color accentColor;
  final Color dividerColor;
  final Color successColor;
  final Color txtPrimaryColor;
  final Color errorColor;
  final Color warningColor;
  final Color infoColor;
  final Color disabledColor;
  final Color highlightColor;
  final Color hoverColor;
  final Color scaffoldBackgroundColor;
  final Color shadowColor;
  final Color splashColor;
  final Color unselectedWidgetColor;
  final Color whiteColor;
  final Color blackColor;
  final Color redColor;
  final Color balanceColor;
  final MaterialColor grayColor;
  final MaterialColor yellowColor;
  final MaterialColor blueColor;
  final Color transparentColor;
  final List<Color> primaryGradientColor;

  const AppColors({
    required this.primaryColor,
    required this.secondaryColor,
    required this.backgroundColor,
    required this.cardBtnColor,
    required this.cardColor,
    required this.txtPrimaryColor,
    required this.textPrimaryColor,
    required this.cardDark,
    required this.textSecondaryColor,
    required this.accentColor,
    required this.dividerColor,
    required this.successColor,
    required this.errorColor,
    required this.warningColor,
    required this.infoColor,
    required this.disabledColor,
    required this.highlightColor,
    required this.hoverColor,
    required this.scaffoldBackgroundColor,
    required this.shadowColor,
    required this.splashColor,
    required this.unselectedWidgetColor,
    required this.whiteColor,
    required this.blackColor,
    required this.redColor,
    required this.grayColor,
    required this.yellowColor,
    required this.balanceColor,
    required this.blueColor,
    required this.transparentColor,
    required this.primaryGradientColor,
  });
}

// Define LIGHT Theme Colors
const AppColors appColorLight = AppColors(
  primaryColor: primaryColor,
  secondaryColor: secondaryColor,
  backgroundColor: backgroundLight,
  cardBtnColor: cardBtnColor,
  txtPrimaryColor: txtPrimaryColor,
  cardColor: cardLight,
  cardDark: cardDark,
  textPrimaryColor: textPrimaryLight,
  textSecondaryColor: textSecondaryLight,
  accentColor: accentColor,
  dividerColor: dividerLight,
  successColor: successColor,
  errorColor: errorColor,
  warningColor: warningColor,
  infoColor: infoColor,
  disabledColor: disabledLight,
  highlightColor: highlightLight,
  hoverColor: hoverLight,
  scaffoldBackgroundColor: scaffoldBackgroundLight,
  shadowColor: shadowLight,
  splashColor: splashLight,
  unselectedWidgetColor: unselectedWidgetLight,
  whiteColor: whiteColor,
  blackColor: blackColor,
  balanceColor: backgroundDark,
  redColor: redColor,
  grayColor: grayColor,
  yellowColor: yellowColor,
  blueColor: blueColor,
  transparentColor: transparentColor,
  primaryGradientColor: primaryGradientColor,
);

// Define DARK Theme Colors
const AppColors appColorDark = AppColors(
  primaryColor: primaryColor,
  secondaryColor: secondaryColor,
  backgroundColor: backgroundDark,
  cardColor: cardDark,
  textPrimaryColor: textPrimaryDark,
  textSecondaryColor: textSecondaryDark,
  txtPrimaryColor: txtPrimaryColor,
  cardDark: cardDark,
  accentColor: accentColor,
  dividerColor: dividerDark,
  cardBtnColor: cardBtnColor,
  successColor: successColor,
  errorColor: errorColor,
  warningColor: warningColor,
  infoColor: infoColor,
  disabledColor: disabledDark,
  highlightColor: highlightDark,
  hoverColor: hoverDark,
  scaffoldBackgroundColor: scaffoldBackgroundDark,
  shadowColor: shadowDark,
  splashColor: splashDark,
  unselectedWidgetColor: unselectedWidgetDark,
  whiteColor: whiteColor,
  blackColor: blackColor,
  balanceColor: backgroundLight,
  redColor: redColor,
  grayColor: grayColor,
  yellowColor: yellowColor,
  blueColor: blueColor,
  transparentColor: transparentColor,
  primaryGradientColor: primaryGradientColor,
);

extension ContextThemeExtension on BuildContext {
  AppColors get appColors =>
      Theme.of(this).brightness == Brightness.light ? appColorLight : appColorDark;

  ThemeData get appTheme => Theme.of(this);
}
