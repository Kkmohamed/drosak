import 'package:drosak/core/resources/assets_values_manager.dart';
import 'package:drosak/core/resources/colors_manager.dart';
import 'package:drosak/core/resources/fonts_manager.dart';
import 'package:drosak/core/resources/height_manager.dart';
import 'package:drosak/core/resources/margin_manager.dart';
import 'package:drosak/core/resources/radius_values_manager.dart';
import 'package:drosak/core/resources/width_manager.dart';
import 'package:drosak/core/widgets/space/vertical_space.dart';
import 'package:drosak/view/explore_app/widgets/app_bar/custom_app_bar_explore_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ExploreAppScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: ColorManager.kBlackColor,
        appBar: CustomAppBarExploreScreen(),
        body: Column(
          children: [
            VerticalSpace(HeightManager.h24),
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.symmetric(horizontal: WidthManager.w30),
                itemCount: 5,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 39,
                  mainAxisSpacing: 34,
                  childAspectRatio: 138 / 108,
                ),
                itemBuilder: (context, index) => Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      bottom: -16,
                      left: -16,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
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
                      ),
                    ),
                    CustomContainerOfNameAndImageExploreScreen(),
                    Positioned(
                      bottom: -16,
                      left: -16,
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: ColorManager.kBlackColor,
                      ),
                    ),
                    Positioned(
                      bottom: -10,
                      left: -10,
                      child: CircleAvatar(
                        backgroundColor: ColorManager.kPrimaryColor,
                        radius: 10,
                        child: Text(
                          "1",
                          style: TextStyle(
                            color: ColorManager.kWhiteColor,
                            fontWeight: FontWeight.w500,
                            fontFamily: FontsName.geDinerOneFont,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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
