import 'package:flutter/material.dart';

class VerticalHeight extends StatelessWidget {
  final double height;
  const VerticalHeight(this.height, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height);
  }
}

class HorizontalWidth extends StatelessWidget {
  final double width;
  const HorizontalWidth(this.width, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: width);
  }
}
