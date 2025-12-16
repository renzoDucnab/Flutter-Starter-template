import 'package:flutter/material.dart';

class ResponsiveHelper {
  static bool isLargeScreen(BuildContext context, {double breakpoint = 800}) {
    final width = MediaQuery.of(context).size.width;
    return width > breakpoint;
  }

  static double screenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double screenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }
}
