import 'package:flutter/material.dart';

class HorizontalSpace extends StatelessWidget {
  const new(this.width, {super.key});
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: width);
  }
}
