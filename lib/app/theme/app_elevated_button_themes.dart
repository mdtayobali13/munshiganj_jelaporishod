import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppElevatedButtonThemes {
  static ElevatedButtonThemeData light = ElevatedButtonThemeData(
    style: ButtonStyle(
      backgroundColor:
          WidgetStateProperty.resolveWith((states) => AppColors.sea),
      foregroundColor:
          WidgetStateProperty.resolveWith((states) => Colors.white),
    ),
  );
}
