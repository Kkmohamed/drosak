import 'package:drosak/core/resources/assets_values_manager.dart';
import 'package:drosak/core/resources/colors_manager.dart';
import 'package:drosak/core/resources/routes_manager.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _animationBottom;
  late Animation<Offset> _animationTop;

  @override
  void initState() {
    super.initState();
    _animationController =
        AnimationController(vsync: this, duration: const Duration(seconds: 1))
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed) {
              Navigator.pushReplacementNamed(
                context,
                RoutesName.kOnBoardingScreen,
              );
            }
          });
    _animationBottom = Tween<Offset>(begin: Offset(0, 1), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeInOut,
          ),
        );
    _animationTop = Tween<Offset>(begin: Offset(0, -1), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeInOut,
          ),
        );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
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
              position: _animationTop,
              child: Image.asset(AssetsValuesManager.kSplashBorderImage),
            ),
            Align(child: Image.asset(AssetsValuesManager.kLogoImage)),
            Align(
              alignment: AlignmentGeometry.bottomEnd,
              child: SlideTransition(
                position: _animationBottom,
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
