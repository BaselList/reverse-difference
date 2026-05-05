import 'package:flutter/material.dart';

import 'app_color.dart';

class AppTypography {
  static TextStyle title1({Color color = AppColors.eerieblack}) {
    return TextStyle(
      fontSize: 18.0,
      fontFamily: 'Nunito',
      letterSpacing: 0.18,
      height: 1.3,
      fontWeight: FontWeight.w800,
      color: color,
    );
  }

  static TextStyle title2({Color color = AppColors.eerieblack}) {
    return TextStyle(
      fontSize: 16.0,
      fontFamily: 'Nunito',
      letterSpacing: 0.16,
      height: 1.4,
      fontWeight: FontWeight.w800,
      color: color,
    );
  }

  static TextStyle subtitle1({Color color = AppColors.eerieblack}) {
    return TextStyle(
      fontSize: 16.0,
      fontFamily: 'Roboto',
      letterSpacing: 0.16,
      height: 1.4,
      fontWeight: FontWeight.w700,
      color: color,
    );
  }

  static TextStyle subtitle2({Color color = AppColors.eerieblack}) {
    return TextStyle(
      fontSize: 14.0,
      fontFamily: 'Roboto',
      letterSpacing: 0.14,
      height: 1.4,
      fontWeight: FontWeight.w700,
      color: color,
    );
  }

  static TextStyle body1({Color color = AppColors.eerieblack}) {
    return TextStyle(
      fontSize: 16.0,
      fontFamily: 'Roboto',
      letterSpacing: 0.16,
      height: 1.4,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle body2({Color color = AppColors.eerieblack}) {
    return TextStyle(
      fontSize: 14.0,
      fontFamily: 'Roboto',
      letterSpacing: 0.14,
      height: 1.4,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }
}
