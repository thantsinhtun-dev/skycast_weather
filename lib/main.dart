import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skycast_weather/routes/app_route.dart';

import 'core/app_themes.dart';

void main() async {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'SkyCast Weather',
      debugShowCheckedModeBanner: false,
      theme: AppThemes.lightTheme,
      routerConfig: goRouter,
    );
  }
}
