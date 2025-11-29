import 'package:flutter/material.dart';

import 'app_color.dart';

abstract class AppTheme{
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColor.white,
    brightness: Brightness.light
  );
  static ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: AppColor.black,
      brightness: Brightness.dark

  );
}