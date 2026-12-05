import 'package:drosak/core/resources/height_manager.dart';
import 'package:drosak/view/on_boarding/widgets/body/custom_page_view_on_boarding_screen.dart';
import 'package:flutter/material.dart';

class OnBoardingScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        color: Colors.green,
        height: HeightManager.h39,
      ),
      body: SafeArea(child: CustomPageViewOnBoardingScreen()),
    );
  }
}
