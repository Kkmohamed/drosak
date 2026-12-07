import 'package:drosak/core/resources/colors_manager.dart';
import 'package:drosak/view/explore_app/widgets/app_bar/custom_app_bar_explore_screen.dart';
import 'package:drosak/view/explore_app/widgets/body/body_explore_screen.dart';
import 'package:flutter/material.dart';

class ExploreAppScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: ColorManager.kBlackColor,
        appBar: CustomAppBarExploreScreen(),
        body: BodyExploreScreen(),
      ),
    );
  }
}
