import 'package:evently_app/common/theme/app_colors.dart';
import 'package:evently_app/common/theme/text_styles.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    colorSchemeSeed: Appcolors.mainLightMode,
    scaffoldBackgroundColor: Appcolors.lightBg,
    appBarTheme: AppBarTheme(
      backgroundColor: Appcolors.lightBg,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: AppTextStyles.style18w500Black.copyWith(
        color: Appcolors.mainTextLightMode,
      ),
    ),
    actionIconTheme: ActionIconThemeData(
      backButtonIconBuilder: (BuildContext context) => Container(
        width: 32,
        height: 32,
        color: Appcolors.lightBg,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Appcolors.strokeDarkMode),
        ),
        child: Icon(
          Icons.arrow_back_ios_new_rounded,
          color: Appcolors.mainLightMode,
        ),
      ),
    ),
    textTheme: _generateTextTheme(Appcolors.mainTextLightMode),
    buttonTheme: ButtonThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Appcolors.mainLightMode),
    ),
  );

  static final ThemeData DarkTheme = ThemeData(
    colorSchemeSeed: Appcolors.mainDarkMode,
    scaffoldBackgroundColor: Appcolors.darkbg,
    appBarTheme: AppBarTheme(
      backgroundColor: Appcolors.darkbg,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: AppTextStyles.style18w500Black.copyWith(
        color: Appcolors.mainTextDarkMode,
      ),
    ),
    actionIconTheme: ActionIconThemeData(
      backButtonIconBuilder: (BuildContext context) => Container(
        width: 32,
        height: 32,
        color: Appcolors.inputs,
        decoration: BoxDecoration(
          color: Appcolors.inputs,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Appcolors.strokeDarkMode),
        ),
        child: Icon(
          Icons.arrow_back_ios_new_rounded,
          color: Appcolors.mainDarkMode,
        ),
      ),
    ),
    textTheme: _generateTextTheme(Appcolors.mainDarkMode),
    buttonTheme: ButtonThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Appcolors.mainDarkMode),
    ),
  );

  static TextTheme _generateTextTheme(Color color) {
    return TextTheme(
      displayLarge: AppTextStyles.style24w600Black.copyWith(color: color),
      displayMedium: AppTextStyles.style20w600Black.copyWith(color: color),
      headlineLarge: AppTextStyles.style18w600Black.copyWith(color: color),
      headlineMedium: AppTextStyles.style18w500Black.copyWith(color: color),
      headlineSmall: AppTextStyles.style18w400Black.copyWith(color: color),
      titleLarge: AppTextStyles.style16w600Black.copyWith(color: color),
      titleMedium: AppTextStyles.style16w500Black.copyWith(color: color),
      titleSmall: AppTextStyles.style16w400Black.copyWith(color: color),
      labelLarge: AppTextStyles.style14w600Black.copyWith(color: color),
      labelMedium: AppTextStyles.style14w500Black.copyWith(color: color),
      labelSmall: AppTextStyles.style14w400Black.copyWith(color: color),
      bodyLarge: AppTextStyles.style12BoldBlack.copyWith(color: color),
      bodyMedium: AppTextStyles.style12w500Black.copyWith(color: color),
      bodySmall: AppTextStyles.style12w400Black.copyWith(color: color),
    );
  }
}
