import 'package:drosak/controller/spalsh_screen/splash_screen_controller.dart';
import 'package:drosak/core/resources/assets_values_manager.dart';
import 'package:drosak/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late SplashScreenController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SplashScreenController(context, this);
  }

  @override
  void dispose() {
    _controller.disposeController();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.kBlackColor,

      body: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SlideTransition(
              position: _controller.animationTop,
              child: Image.asset(AssetsValuesManager.kSplashBorderImage),
            ),
            Align(child: Image.asset(AssetsValuesManager.kLogoImage)),
            Align(
              alignment: AlignmentGeometry.bottomEnd,
              child: SlideTransition(
                position: _controller.animationBottom,
                child: Image.asset(
                  AssetsValuesManager.kSplashBorderImageBottom,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
