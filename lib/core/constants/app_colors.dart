import 'package:flutter/material.dart';

class AppColors {

  static const favoriteColor = Colors.redAccent;
  static const aliveColor = Colors.green;
  static const deadColor = Colors.red;
  static const themeButtonColor = Color(0xFF00A859);
  static const defaultColor = Color(0xFF757575);

  /*static const blackTextColor = Colors.black;
  static const whiteTextColor = Colors.white;*/










  static const mainColor = Color(0xFF00A859);
  static const secondaryColor = Color(0xFF42B4CA);

  static const lightBackground = Colors.white;
  static const lightSurface = Color(0xFFF5F5F5);
  static const lightTextPrimary = Color(0xFF212121);
  static const lightTextSecondary = Color(0xFF757575);
  static const lightDivider = Color(0xFFE0E0E0);
  static const lightCardBackground = Colors.white;
  static const lightIconColor = Color(0xFF212121);
  static const lightShadowColor = Color(0x26000000);

  static const darkBackground = Color(0xFF121212);
  static const darkSurface = Color(0xFF1E1E1E);
  static const darkTextPrimary = Colors.white;
  static const darkTextSecondary = Color(0xFFB0B0B0);
  static const darkDivider = Color(0xFF333333);
  static const darkCardBackground = Color(0xFF2C2C2C);
  static const darkIconColor = Colors.white;
  static const darkShadowColor = Color(0x4D000000);

  static Color backgroundColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkBackground
        : lightBackground;
  }

  static Color cardColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkCardBackground
        : lightCardBackground;
  }

  static Color textPrimaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkTextPrimary
        : lightTextPrimary;
  }

  static Color textSecondaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkTextSecondary
        : lightTextSecondary;
  }

  static Color iconColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkIconColor
        : lightIconColor;
  }

  static Color shadowColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkShadowColor
        : lightShadowColor;
  }

  static Color dividerColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkDivider
        : lightDivider;
  }
}