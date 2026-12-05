import 'package:drosak/core/resources/colors_manager.dart';
import 'package:drosak/core/resources/const_values.dart';
import 'package:drosak/core/resources/height_manager.dart';
import 'package:drosak/view/on_boarding/widgets/body/custom_page_view_on_boarding_screen.dart';
import 'package:flutter/material.dart';

class OnBoardingScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        color: ColorManager.kPrimaryColor,
        height: HeightManager.h39,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              ConstValue.skip,
              style: TextStyle(
                fontFamily: 'ge-diner-one',
                fontSize: 15,
                color: ColorManager.kWhiteColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              ConstValue.next,
              style: TextStyle(
                fontFamily: 'ge-diner-one',
                fontSize: 15,
                color: ColorManager.kWhiteColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(child: CustomPageViewOnBoardingScreen()),
    );
  }
}
