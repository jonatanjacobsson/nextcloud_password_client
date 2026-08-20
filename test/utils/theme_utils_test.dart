// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:nextcloud_password_client/enums/themes.dart';
import 'package:nextcloud_password_client/models/server_config_model.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/theme_utils.dart';

void main() {
  test('getting theme by id', () {
    ServerConfigModel serverConfig = ServerConfigModel();

    // Themes.light maps to the Nextcloud light theme.
    ThemeData light =
        ThemeUtils.getTheme(Themes.light, serverConfigModel: serverConfig);
    ThemeData lightReference = buildNcTheme(Brightness.light);

    expect(light.brightness, Brightness.light);
    expect(light.colorScheme.primary, lightReference.colorScheme.primary);
    expect(light.scaffoldBackgroundColor,
        lightReference.scaffoldBackgroundColor);
    expect(light.extension<NcTheme>(), isNotNull);

    // Themes.dark maps to the Nextcloud dark theme.
    ThemeData dark =
        ThemeUtils.getTheme(Themes.dark, serverConfigModel: serverConfig);
    ThemeData darkReference = buildNcTheme(Brightness.dark);

    expect(dark.brightness, Brightness.dark);
    expect(dark.colorScheme.primary, darkReference.colorScheme.primary);
    expect(
        dark.scaffoldBackgroundColor, darkReference.scaffoldBackgroundColor);
    expect(dark.extension<NcTheme>(), isNotNull);

    // Themes.nextcloud maps to a light Nextcloud theme branded with the
    // server theming color.
    Color serverPrimary = Color(int.parse(
        serverConfig.serverThemeColorPrimary.replaceFirst('#', '0xff')));
    ThemeData nextcloud =
        ThemeUtils.getTheme(Themes.nextcloud, serverConfigModel: serverConfig);
    ThemeData nextcloudReference =
        buildNcTheme(Brightness.light, serverPrimary: serverPrimary);

    expect(nextcloud.brightness, Brightness.light);
    expect(nextcloud.colorScheme.primary, serverPrimary);
    expect(nextcloud.scaffoldBackgroundColor,
        nextcloudReference.scaffoldBackgroundColor);
    expect(nextcloud.extension<NcTheme>(), isNotNull);
    expect(
        nextcloud.extension<NcTheme>()!.colors.backgroundPlain, serverPrimary);

    // Without an explicit server config a default one is used.
    ThemeData nextcloudDefault = ThemeUtils.getTheme(Themes.nextcloud);

    expect(nextcloudDefault.brightness, Brightness.light);
    expect(nextcloudDefault.colorScheme.primary, serverPrimary);
    expect(nextcloudDefault.extension<NcTheme>(), isNotNull);

    // Themes.custom builds a Nextcloud theme from the configured custom
    // color and brightness.
    ThemeData custom =
        ThemeUtils.getTheme(Themes.custom, serverConfigModel: serverConfig);

    expect(custom.brightness, Brightness.light);
    expect(custom.extension<NcTheme>(), isNotNull);
    expect(custom.extension<NcTheme>()!.colors.backgroundPlain,
        NcColors.nextcloudBlue);

    ThemeData customRed = ThemeUtils.getTheme(Themes.custom,
        serverConfigModel: serverConfig, customThemeColor: '#FF0000');

    expect(customRed.extension<NcTheme>()!.colors.backgroundPlain,
        const Color(0xFFFF0000));

    ThemeData customDark = ThemeUtils.getTheme(Themes.custom,
        serverConfigModel: serverConfig, customThemeDark: true);

    expect(customDark.brightness, Brightness.dark);
    expect(customDark.extension<NcTheme>(), isNotNull);

    // Themes.system falls back to the Nextcloud light theme.
    ThemeData system =
        ThemeUtils.getTheme(Themes.system, serverConfigModel: serverConfig);

    expect(system.brightness, Brightness.light);
    expect(system.colorScheme.primary, lightReference.colorScheme.primary);
    expect(system.scaffoldBackgroundColor,
        lightReference.scaffoldBackgroundColor);
    expect(system.extension<NcTheme>(), isNotNull);
  });
}
