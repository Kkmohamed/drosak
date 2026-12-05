import 'package:drosak/core/resources/assets_values_manager.dart';
import 'package:drosak/core/resources/const_values.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class OnBoardingScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                AssetsValuesManager.kOnBoardingImage1,
                height: 200,
              ),
              SizedBox(height: 50),
              Text(
                ConstValue.kOnBoardingText1,
                style: TextStyle(
                  fontFamily: 'AA-GALAXY',
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
