import 'package:drosak/core/resources/const_values.dart';
import 'package:drosak/core/resources/routes_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyApp extends StatelessWidget {
  const new({super.key, required this.routesName});
  final String routesName;
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(
        ConstValue.widthDesignScreen,
        ConstValue.heghtDesignScreen,
      ),
      child: MaterialApp(
        routes: RoutesManager.routes,
        initialRoute: routesName,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
