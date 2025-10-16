import 'package:flutter/material.dart';

class WidthSpaceWidgets extends StatelessWidget {
  final double width;
  WidthSpaceWidgets({required this.width});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: width);
  }
}

class HightSpaceWidgets extends StatelessWidget {
  final double height;
  HightSpaceWidgets({required this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height);
  }
}
