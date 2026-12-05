import 'package:drosak/core/resources/const_values.dart';
import 'package:drosak/view/on_boarding/widgets/body/custom_item_on_boarding_screen.dart';
import 'package:flutter/material.dart';

class CustomPageViewOnBoardingScreen extends StatelessWidget {
  const new({super.key, required this.controller});
  final PageController controller;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: PageView.builder(
        controller: controller,
        itemBuilder: (context, index) {
          return CustomItemOnBoardingScreen(
            onBoardingModel: ConstListValues.listOnBoardingImage[index],
          );
        },
        itemCount: ConstListValues.listOnBoardingImage.length,
      ),
    );
  }
}
