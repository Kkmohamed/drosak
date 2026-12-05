import 'package:drosak/core/resources/routes_manager.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const new({super.key, required this.routesName});
  final String routesName;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: RoutesManager.routes,
      initialRoute: routesName,
      debugShowCheckedModeBanner: false,
    );
  }
}
