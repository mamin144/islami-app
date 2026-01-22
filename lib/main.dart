import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:islamy/feature/quran/OuranView.dart';
import 'package:islamy/feature/quran/quran_details.dart';

import 'core/Theme/ThemeData.dart';
import 'home_page/HomeScreen.dart';
import 'splash/Splash_Screen.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => MaterialApp(
        useInheritedMediaQuery: true,
        builder: DevicePreview.appBuilder,
        debugShowCheckedModeBanner: false,
        initialRoute: HomeScreen.routeName,

        routes: {
          SplashScreen.routeName: (context) => SplashScreen(),
          HomeScreen.routeName: (context) => HomeScreen(),
          QuranView.routeName: (context) => QuranView(),
          QuranDetails.routeName: (context) => QuranDetails(),
        },
        theme: ThemeManger.themeData,

        // home: SplashScreen(),
      ),
    ),
  );
}
