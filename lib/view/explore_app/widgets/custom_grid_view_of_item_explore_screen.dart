import 'package:drosak/core/resources/width_manager.dart';
import 'package:drosak/view/explore_app/widgets/custom_item_explore_screen.dart';
import 'package:flutter/material.dart';

class CustomGridViewOfItemExploreScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.builder(
        padding: EdgeInsets.symmetric(horizontal: WidthManager.w30),
        itemCount: 5,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 39,
          mainAxisSpacing: 34,
          childAspectRatio: 138 / 108,
        ),
        itemBuilder: (context, index) => CustomItemExploreScreen(),
      ),
    );
  }
}
