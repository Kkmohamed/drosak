import 'dart:async';

import 'package:drosak/core/resources/const_values.dart';
import 'package:drosak/core/resources/duration_values_manager.dart';
import 'package:drosak/core/resources/routes_manager.dart';
import 'package:flutter/material.dart';

class OnBoardingController {
  int currentIndex = 0;
  PageController pageControllerOnBoardingScreen = PageController(
    initialPage: 0,
  );

  late StreamController<int> streamControllerDotIndicator;
  late Sink<int> inputDotIndicator;
  late Stream<int> outputDotIndicator;
  OnBoardingController() {
    initController();
  }

  void initController() {
    streamControllerDotIndicator = StreamController();
    inputDotIndicator = streamControllerDotIndicator.sink;
    outputDotIndicator = streamControllerDotIndicator.stream;
    inputDotIndicator.add(currentIndex);
  }

  void disposeController() {
    streamControllerDotIndicator.close();
    inputDotIndicator.close();
  }

  void goNext() {
    if (currentIndex + 1 >= ConstListValues.listOnBoardingImage.length) {
      currentIndex = 0;
    } else {
      currentIndex++;
    }
    pageControllerOnBoardingScreen.animateToPage(
      currentIndex,
      duration: Duration(seconds: DurationValuesManager.s1),
      curve: Curves.easeInOut,
    );
    inputDotIndicator.add(currentIndex);
  }

  void skip(BuildContext context) {
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(RoutesName.kExploreAppScreen, (route) => false);
  }
}
