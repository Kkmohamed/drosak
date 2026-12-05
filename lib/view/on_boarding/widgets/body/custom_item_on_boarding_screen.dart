import 'package:drosak/core/resources/fonts_manager.dart';
import 'package:drosak/core/resources/height_manager.dart';
import 'package:drosak/core/widgets/space/vertical_space.dart';
import 'package:drosak/model/on_boarding/on_boarding_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomItemOnBoardingScreen extends StatelessWidget {
  const new({super.key, required this.onBoardingModel});
  final OnBoardingModel onBoardingModel;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(onBoardingModel.image, height: HeightManager.h200),
          VerticalSpace(HeightManager.h50),
          Text(
            textAlign: TextAlign.center,
            onBoardingModel.text,
            style: TextStyle(
              fontFamily: FontsName.aaGalaxyFont,
              fontWeight: FontWeight.bold,
              fontSize: FontsSize.f20,
            ),
          ),
        ],
      ),
    );
  }
}
