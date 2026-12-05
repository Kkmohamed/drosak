import 'package:drosak/core/resources/const_values.dart';
import 'package:drosak/view/on_boarding/widgets/body/custom_page_view_on_boarding_screen.dart';
import 'package:drosak/view/on_boarding/widgets/bottom_nav_bar/custom_bottom_nav_bar_on_boarding_screen.dart';
import 'package:flutter/material.dart';

class OnBoardingScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomBottomNavBarOnBoardingScreen(
        dotCount: ConstListValues.listOnBoardingImage.length,
        currentDot: 0,
      ),
      body: SafeArea(child: CustomPageViewOnBoardingScreen()),
    );
  }
}
