import 'package:drosak/view/explore_app/screens/explore_app_screen.dart';
import 'package:drosak/view/on_boarding/screen/on_boarding_screen.dart';
import 'package:drosak/view/splash_screen/screens/splash_screen.dart';
import 'package:flutter/material.dart';

class RoutesManager {
  static Map<String, WidgetBuilder> routes = {
    RoutesName.kSplashScreen: (context) => const SplashScreen(),
    RoutesName.kOnBoardingScreen: (context) => const OnBoardingScreen(),
    RoutesName.kExploreAppScreen: (context) => const ExploreAppScreen(),
  };
}

class RoutesName {
  static const String kSplashScreen = '/kSplashScreen';
  static const String kOnBoardingScreen = '/kOnBoardingScreen';
  static const String kExploreAppScreen = '/kExploreAppScreen';
}
