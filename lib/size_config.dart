import 'package:flutter/material.dart';

class SizeConfig {
  static late MediaQueryData _mediaQueryData;
  static double screenWidth = 0;
  static double screenHeight = 0;
  static Orientation orientation = Orientation.portrait;

  void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;
    orientation = _mediaQueryData.orientation;
  }
}

const double figmaDesignWidth = 375;
const double figmaDesignHeight = 812;

// RESPONSIVE HEIGHT
double getProportionateScreenHeight(double inputHeight) {
  return (inputHeight / figmaDesignHeight) * SizeConfig.screenHeight;
}

// RESPONSIVE WIDTH
double getProportionateScreenWidth(double inputWidth) {
  return (inputWidth / figmaDesignWidth) * SizeConfig.screenWidth;
}
