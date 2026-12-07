import 'package:drosak/core/resources/assets_values_manager.dart';
import 'package:drosak/core/resources/colors_manager.dart';
import 'package:drosak/core/resources/fonts_manager.dart';
import 'package:drosak/core/resources/margin_manager.dart';
import 'package:drosak/core/resources/radius_values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomContainerOfNameAndImageExploreScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: ColorManager.kBlackColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: ColorManager.kPrimaryColor,
            blurRadius: 15,
            blurStyle: BlurStyle.outer,
            offset: Offset(0, 0),
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            alignment: Alignment.center,
            width: double.infinity,
            margin: EdgeInsets.symmetric(
              horizontal: MarginManager.mw5,
              vertical: MarginManager.mh5,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(RadiusValuesManager.br12),
              color: ColorManager.kPrimaryColor,
            ),
            child: Text(
              "المراحل التعليمية",
              style: TextStyle(
                color: ColorManager.kWhiteColor,
                fontFamily: FontsName.geDinerOneFont,
                fontWeight: FontWeight.w500,
                fontSize: FontsSize.f15,
              ),
            ),
          ),
          Expanded(
            child: SvgPicture.asset(AssetsValuesManager.kOnBoardingImage1),
          ),
        ],
      ),
    );
  }
}
