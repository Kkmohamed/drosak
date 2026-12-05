import 'package:dots_indicator/dots_indicator.dart';
import 'package:drosak/core/resources/colors_manager.dart';
import 'package:drosak/core/resources/const_values.dart';
import 'package:drosak/core/resources/fonts_manager.dart';
import 'package:drosak/core/resources/height_manager.dart';
import 'package:drosak/core/resources/padding_manager.dart';
import 'package:flutter/material.dart';

class CustomBottomNavBarOnBoardingScreen extends StatelessWidget {
  const new({
    super.key,
    this.onPressedNext,
    this.onPressedSkip,
    required this.dotCount,
    required this.outPutDotIndicator,
  });
  final int dotCount;

  final void Function()? onPressedNext;
  final void Function()? onPressedSkip;
  final Stream<int> outPutDotIndicator;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: PaddingManager.pw12,
        vertical: PaddingManager.ph10,
      ),
      color: ColorManager.kPrimaryColor,
      height: HeightManager.h39,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: onPressedSkip,
            child: CustomText(text: ConstValue.skip),
          ),
          Directionality(
            textDirection: TextDirection.rtl,
            child: StreamBuilder<int>(
              stream: outPutDotIndicator,
              builder: (context, snapshot) => DotsIndicator(
                decorator: DotsDecorator(
                  activeColor: ColorManager.kWhiteColor,
                  color: ColorManager.kWhiteColor.withValues(alpha: 0.3),
                ),
                dotsCount: dotCount,
                position: snapshot.data == null ? 0 : snapshot.data!.toDouble(),
              ),
            ),
          ),
          InkWell(
            onTap: onPressedNext,
            child: CustomText(text: ConstValue.next),
          ),
        ],
      ),
    );
  }
}

class CustomText extends StatelessWidget {
  const new({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: FontsManager.geDinerOneFont,
        fontSize: 15,
        color: ColorManager.kWhiteColor,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
