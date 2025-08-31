import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';

class AppThemes {
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    cardColor: appColorLight.cardColor,
    disabledColor: appColorLight.disabledColor,
    dividerColor: appColorLight.dividerColor,
    highlightColor: appColorLight.highlightColor,
    hoverColor: appColorLight.hoverColor,
    indicatorColor: appColorLight.infoColor,
    primaryColor: appColorLight.primaryColor,
    //  scaffoldBackgroundColor: Color.fromARGB(255, 172, 166, 166),
    scaffoldBackgroundColor: Colors.white,
    shadowColor: appColorLight.shadowColor,
    // splashColor: appColorLight.splashColor,
    splashColor: Colors.white,
    unselectedWidgetColor: appColorLight.unselectedWidgetColor,
    cardTheme: const CardThemeData(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
      clipBehavior: Clip.antiAlias,
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(
        color: appColorLight.textSecondaryColor.withValues(alpha: 0.5),
        fontWeight: FontWeight.w500,
        fontSize: 16.0,
      ),
    ),
    textTheme: TextTheme(
      displayLarge: TextStyle(color: appColorLight.textPrimaryColor, fontSize: 57.0),
      displayMedium: TextStyle(color: appColorLight.textPrimaryColor, fontSize: 45.0),
      displaySmall: TextStyle(color: appColorLight.textPrimaryColor, fontSize: 36.0),
      headlineLarge: TextStyle(color: appColorLight.textPrimaryColor, fontSize: 32.0),
      headlineMedium: TextStyle(color: appColorLight.textPrimaryColor, fontSize: 28.0),
      headlineSmall: TextStyle(color: appColorLight.textPrimaryColor, fontSize: 24.0),
      titleLarge: TextStyle(color: appColorLight.textPrimaryColor, fontSize: 22.0),
      titleMedium: TextStyle(color: appColorLight.textPrimaryColor, fontSize: 16.0),
      titleSmall: TextStyle(color: appColorLight.textPrimaryColor, fontSize: 14.0),
      labelLarge: TextStyle(color: appColorLight.textPrimaryColor, fontSize: 14.0),
      labelMedium: TextStyle(color: appColorLight.textPrimaryColor, fontSize: 12.0),
      labelSmall: TextStyle(color: appColorLight.textPrimaryColor, fontSize: 11.0),
      bodyLarge: TextStyle(color: appColorLight.textPrimaryColor, fontSize: 16.0),
      bodyMedium: TextStyle(color: appColorLight.textPrimaryColor, fontSize: 14.0),
      bodySmall: TextStyle(color: appColorLight.textPrimaryColor, fontSize: 12.0),
    ),
    checkboxTheme: const CheckboxThemeData(),
    switchTheme: const SwitchThemeData().copyWith(),
    radioTheme: const RadioThemeData(
      visualDensity: VisualDensity(
        horizontal: VisualDensity.minimumDensity,
        vertical: VisualDensity.minimumDensity,
      ),
      // fillColor: colorPrimaryLight
    ),
    appBarTheme: AppBarTheme(
      color: appColorLight.backgroundColor,
      iconTheme: const IconThemeData(color: Colors.white),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
    ),
    bottomAppBarTheme: const BottomAppBarThemeData(color: Colors.white),
    dialogTheme: DialogThemeData(backgroundColor: appColorLight.scaffoldBackgroundColor),
  );
  static final darkTheme = ThemeData(
    brightness: Brightness.light,
    cardColor: appColorDark.cardColor,
    disabledColor: appColorDark.disabledColor,
    dividerColor: appColorDark.dividerColor,
    highlightColor: appColorDark.highlightColor,
    hoverColor: appColorDark.hoverColor,
    indicatorColor: appColorDark.infoColor,
    primaryColor: appColorDark.primaryColor,
    scaffoldBackgroundColor: appColorDark.scaffoldBackgroundColor,
    shadowColor: appColorDark.shadowColor,
    splashColor: appColorDark.splashColor,
    unselectedWidgetColor: appColorDark.unselectedWidgetColor,
    cardTheme: const CardThemeData(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
      clipBehavior: Clip.antiAlias,
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(
        color: appColorDark.textSecondaryColor.withValues(alpha: 0.5),
        fontWeight: FontWeight.w500,
        fontSize: 16.0,
      ),
    ),
    textTheme: TextTheme(
      displayLarge: TextStyle(color: appColorDark.textPrimaryColor, fontSize: 57.0),
      displayMedium: TextStyle(color: appColorDark.textPrimaryColor, fontSize: 45.0),
      displaySmall: TextStyle(color: appColorDark.textPrimaryColor, fontSize: 36.0),
      headlineLarge: TextStyle(color: appColorDark.textPrimaryColor, fontSize: 32.0),
      headlineMedium: TextStyle(color: appColorDark.textPrimaryColor, fontSize: 28.0),
      headlineSmall: TextStyle(color: appColorDark.textPrimaryColor, fontSize: 24.0),
      titleLarge: TextStyle(color: appColorDark.textPrimaryColor, fontSize: 22.0),
      titleMedium: TextStyle(color: appColorDark.textPrimaryColor, fontSize: 16.0),
      titleSmall: TextStyle(color: appColorDark.textPrimaryColor, fontSize: 14.0),
      labelLarge: TextStyle(color: appColorDark.textPrimaryColor, fontSize: 14.0),
      labelMedium: TextStyle(color: appColorDark.textPrimaryColor, fontSize: 12.0),
      labelSmall: TextStyle(color: appColorDark.textPrimaryColor, fontSize: 11.0),
      bodyLarge: TextStyle(color: appColorDark.textPrimaryColor, fontSize: 16.0),
      bodyMedium: TextStyle(color: appColorDark.textPrimaryColor, fontSize: 14.0),
      bodySmall: TextStyle(color: appColorDark.textPrimaryColor, fontSize: 12.0),
    ),
    checkboxTheme: const CheckboxThemeData(),
    switchTheme: const SwitchThemeData().copyWith(),
    radioTheme: const RadioThemeData(
      visualDensity: VisualDensity(
        horizontal: VisualDensity.minimumDensity,
        vertical: VisualDensity.minimumDensity,
      ),
      // fillColor: colorPrimaryLight
    ),
    appBarTheme: AppBarTheme(
      color: appColorDark.backgroundColor,
      iconTheme: const IconThemeData(color: Colors.white),
    ),
    bottomAppBarTheme: const BottomAppBarThemeData(color: Colors.white),
    dialogTheme: DialogThemeData(backgroundColor: appColorDark.scaffoldBackgroundColor),
  );
}

SystemUiOverlayStyle lightOverlayStyle = const SystemUiOverlayStyle(
  systemStatusBarContrastEnforced: true,
  statusBarColor: Colors.transparent,
  statusBarIconBrightness: Brightness.light,
  systemNavigationBarContrastEnforced: false,
  systemNavigationBarColor: Colors.transparent,
  systemNavigationBarDividerColor: Colors.transparent,
  systemNavigationBarIconBrightness: Brightness.dark,
);

const SystemUiOverlayStyle darkOverlayStyle = SystemUiOverlayStyle(
  systemStatusBarContrastEnforced: false,
  statusBarColor: Colors.transparent,
  statusBarIconBrightness: Brightness.light,
  systemNavigationBarContrastEnforced: false,
  systemNavigationBarColor: Colors.transparent,
  systemNavigationBarDividerColor: Colors.transparent,
  systemNavigationBarIconBrightness: Brightness.light,
);
