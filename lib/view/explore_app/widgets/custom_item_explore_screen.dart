import 'package:drosak/core/resources/colors_manager.dart';
import 'package:drosak/view/explore_app/widgets/custom_container_of_name_and_image_explore_screen.dart';
import 'package:drosak/view/explore_app/widgets/custom_number_order_explore_screen.dart';
import 'package:drosak/view/explore_app/widgets/custom_shadow_container_explore_screen.dart';
import 'package:flutter/material.dart';

class CustomItemExploreScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        CustomShadowContainerExploreScreen(),
        CustomContainerOfNameAndImageExploreScreen(),
        Positioned(
          bottom: -16,
          left: -16,
          child: CircleAvatar(
            radius: 16,
            backgroundColor: ColorManager.kBlackColor,
          ),
        ),
        CustomNumberOrderExploreScreen(),
      ],
    );
  }
}
