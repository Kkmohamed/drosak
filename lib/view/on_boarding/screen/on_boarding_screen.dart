import 'package:drosak/controller/on_boarding/on_boarding_controller.dart';
import 'package:drosak/core/resources/const_values.dart';
import 'package:drosak/view/on_boarding/widgets/body/custom_page_view_on_boarding_screen.dart';
import 'package:drosak/view/on_boarding/widgets/bottom_nav_bar/custom_bottom_nav_bar_on_boarding_screen.dart';
import 'package:flutter/material.dart';

class OnBoardingScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  late OnBoardingController _controller;
  @override
  void initState() {
    super.initState();
    _controller = OnBoardingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomBottomNavBarOnBoardingScreen(
        outPutDotIndicator: _controller.outputDotIndicator,
        dotCount: ConstListValues.listOnBoardingImage.length,
        onPressedNext: () {
          _controller.goNext();
        },
        onPressedSkip: () {
          _controller.skip(context);
        },
      ),
      body: SafeArea(
        child: CustomPageViewOnBoardingScreen(
          controller: _controller.pageControllerOnBoardingScreen,
        ),
      ),
    );
  }
}
