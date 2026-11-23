import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppSwitchThemes {
  static SwitchThemeData light = SwitchThemeData(
    trackColor: WidgetStateProperty.resolveWith((states) {
      return AppColors.sea.shade900;
    }),
    thumbColor: WidgetStateProperty.resolveWith((states) {
      return AppColors.sea.shade700;
    }),
  );

  static SwitchThemeData dark = SwitchThemeData(
    trackColor: WidgetStateProperty.resolveWith((states) {
      return AppColors.sea.shade900;
    }),
    thumbColor: WidgetStateProperty.resolveWith((states) {
      return AppColors.sea;
    }),
  );
}
