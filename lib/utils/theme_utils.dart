// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:nextcloud_password_client/enums/themes.dart';
import 'package:nextcloud_password_client/models/server_config_model.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';

class ThemeUtils {

  static ThemeData getTheme(
    Themes theme,
    {ServerConfigModel? serverConfigModel,
    String customThemeColor = '#00679E',
    bool customThemeDark = false}) {

    switch (theme) {

      case Themes.dark:

        return buildNcTheme(Brightness.dark);

      case Themes.custom:

        return buildNcTheme(
            customThemeDark ? Brightness.dark : Brightness.light,
            serverPrimary: parseHexColor(customThemeColor));

      case Themes.nextcloud:

        serverConfigModel ??= ServerConfigModel();

        return buildNcTheme(Brightness.light,
            serverPrimary:
                parseHexColor(serverConfigModel.serverThemeColorPrimary));

      case Themes.light:

      default:

        return buildNcTheme(Brightness.light);
    }

  }

  /// Parses a '#RRGGBB' color, falling back to the Nextcloud blue when the
  /// value is missing or malformed.
  static Color? parseHexColor(String hexColor) {
    if (hexColor.isEmpty) {
      return null;
    }

    int? value = int.tryParse(hexColor.replaceFirst('#', '0xff'));

    return value == null ? null : Color(value);
  }

}
