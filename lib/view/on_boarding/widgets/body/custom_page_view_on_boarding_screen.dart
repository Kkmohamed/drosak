import 'package:drosak/core/resources/const_values.dart';
import 'package:drosak/view/on_boarding/widgets/body/custom_item_on_boarding_screen.dart';
import 'package:flutter/material.dart';

class CustomPageViewOnBoardingScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      itemBuilder: (context, index) {
        return CustomItemOnBoardingScreen(
          onBoardingModel: ConstListValues.listOnBoardingImage[index],
        );
      },
      itemCount: ConstListValues.listOnBoardingImage.length,
    );
  }
}
