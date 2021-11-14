import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/enums/themes.dart';
import 'package:nextcloud_password_client/themes/custom_theme.dart';
import 'package:nextcloud_password_client/themes/nextcloud_theme.dart';
import 'package:nextcloud_password_client/themes/system_theme.dart';

class ThemeUtils {
  static ThemeData getTheme(Themes theme) {
    switch (theme) {
      case Themes.system:
        return SystemTheme();
      case Themes.dark:
        return ThemeData.dark();
      case Themes.light:
        return ThemeData.light();
      case Themes.custom:
        return CustomTheme();
      case Themes.nextcloud:
      default:
        return CustomThemes.nextcloudTheme;
    }
  }
}
