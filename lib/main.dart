import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:drosak/app/my_app.dart';
import 'package:drosak/core/resources/routes_manager.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  String routeName = await checkWhichScreen();
  runApp(MyApp(routesName: routeName));
}

Future<String> checkWhichScreen() async {
  String? androidVersion = await getAndroidVersion();
  if (androidVersion != null) {
    if (int.parse(androidVersion) >= 12) {
      return RoutesName.kSplashScreen;
    }
  }
  return RoutesName.kOnBoardingScreen;
}

Future<String?> getAndroidVersion() async {
  if (Platform.isAndroid) {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    print(androidInfo.version.release);
    return (androidInfo.version.release);
  }
  return null;
}
