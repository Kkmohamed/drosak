import 'package:drosak/core/resources/assets_values_manager.dart';
import 'package:drosak/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.kBlackColor,

      body: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(AssetsValuesManager.kSplashBorderImage),
            Align(child: Image.asset(AssetsValuesManager.kLogoImage)),
            Align(
              alignment: AlignmentGeometry.bottomEnd,
              child: Image.asset(AssetsValuesManager.kSplashBorderImageBottom),
            ),
          ],
        ),
      ),
    );
  }
}
