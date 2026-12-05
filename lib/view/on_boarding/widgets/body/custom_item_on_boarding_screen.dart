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
          SvgPicture.asset(onBoardingModel.image, height: 200),
          SizedBox(height: 50),
          Text(
            textAlign: TextAlign.center,
            onBoardingModel.text,
            style: TextStyle(
              fontFamily: 'AA-GALAXY',
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}
