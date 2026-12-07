import 'package:drosak/core/resources/height_manager.dart';
import 'package:drosak/core/widgets/space/vertical_space.dart';
import 'package:drosak/view/explore_app/widgets/custom_grid_view_of_item_explore_screen.dart';
import 'package:flutter/material.dart';

class BodyExploreScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        VerticalSpace(HeightManager.h24),
        CustomGridViewOfItemExploreScreen(),
      ],
    );
  }
}
