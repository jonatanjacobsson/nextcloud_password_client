// Flutter imports:
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Package imports:
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:locale_switcher/locale_switcher.dart';
import 'package:nextcloud_password_client/widgets/dropdowns/theme_selection_dropdown%20.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/constants/menu_constants.dart';
import 'package:nextcloud_password_client/constants/settings_list_items.dart';
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/widgets/menu/selection_handler.dart';
import 'package:nextcloud_password_client/enums/themes.dart';
import 'package:nextcloud_password_client/provider/nextcloud_provider.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/theme_utils.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';

Widget settingsDetailScreen(
  BuildContext context,
  SettingsItems selectedSetting,
) {
  NcColors nc = context.ncColors;

  switch (selectedSetting) {
    case SettingsItems.login:
      return Expanded(
        child: _settingsSection(
          context,
          AppLocalizations.of(context)!.login,
          [
            OutlinedButton(
              onPressed: () {
                context.read<ViewState>().handleLogout(context);
              },
              child: Text(AppLocalizations.of(context)!.logout),
            ),
          ],
        ),
      );

    case SettingsItems.system:
      return Expanded(
        child: _settingsSection(
          context,
          AppLocalizations.of(context)!.systemMenu,
          [
            LocaleSwitcher.menu(
              title: AppLocalizations.of(context)!.languageSelection,
            ),

            Divider(height: NcDimens.baseline * 8, color: nc.border),

            // Label-over-control block for the synchronisation interval.
            Text(
              AppLocalizations.of(context)!.syncRate,
              style: TextStyle(
                color: nc.textMaxcontrast,
                fontSize: NcDimens.fontSizeSmall,
              ),
            ),

            const SizedBox(height: NcDimens.baseline),

            SizedBox(
              width: 280,
              child: TextField(
                controller: TextFieldController.refreshRateController,
                keyboardType: TextInputType.number,
                showCursor: true,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
            ),

            const SizedBox(height: NcDimens.baseline * 3),

            ElevatedButton(
              onPressed: () {
                final parsed = int.parse(
                    TextFieldController.refreshRateController.text);
                final rate = parsed < minRefreshRateInSeconds
                    ? minRefreshRateInSeconds
                    : parsed;
                TextFieldController.refreshRateController.text = '$rate';
                context.read<ConfigViewModel>().refreshRateInSeconds = rate;
                NextcloudProvider().retrieveObjects(context, rate);
              },
              child: Text(AppLocalizations.of(context)!.save),
            ),
          ],
        ),
      );

    case SettingsItems.themes:
      ConfigViewModel configViewModel = context.watch<ConfigViewModel>();

      return Expanded(
        child: _settingsSection(
          context,
          AppLocalizations.of(context)!.themes,
          [
            const SizedBox(width: 280, child: ThemeSelectionDropDown()),
            if (configViewModel.selectedTheme == Themes.custom) ...[
              const SizedBox(height: NcDimens.baseline * 4),
              Text(
                AppLocalizations.of(context)!.customThemeColor,
                style: TextStyle(
                  color: nc.textMaxcontrast,
                  fontSize: NcDimens.fontSizeSmall,
                ),
              ),
              const SizedBox(height: NcDimens.baseline * 2),
              BlockPicker(
                pickerColor:
                    ThemeUtils.parseHexColor(configViewModel.customThemeColor) ??
                        NcColors.nextcloudBlue,
                availableColors: const [
                  NcColors.nextcloudBlue,
                  Color(0xFF0082C9),
                  Color(0xFF007380),
                  Color(0xFF00885E),
                  Color(0xFF497F00),
                  Color(0xFF8A6A00),
                  Color(0xFFA5540A),
                  Color(0xFFBA3A0F),
                  Color(0xFFC2226B),
                  Color(0xFF9A1FB8),
                  Color(0xFF6A46C2),
                  Color(0xFF3B5998),
                  Color(0xFF54595F),
                  Color(0xFF222222),
                ],
                onColorChanged: (Color color) {
                  configViewModel.customThemeColor =
                      '#${color.toARGB32().toRadixString(16).padLeft(8, '0').substring(2)}';
                },
              ),
              const SizedBox(height: NcDimens.baseline * 2),
              SizedBox(
                width: 280,
                child: CheckboxListTile(
                  title:
                      Text(AppLocalizations.of(context)!.customThemeDarkMode),
                  value: configViewModel.customThemeDark,
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  onChanged: (bool? value) {
                    configViewModel.customThemeDark = value ?? false;
                  },
                ),
              ),
            ],
          ],
        ),
      );

    case SettingsItems.about:
      return Expanded(
        child: _settingsSection(
          context,
          AppLocalizations.of(context)!.about,
          [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.help_outline, size: 20),
              title: Text(AppLocalizations.of(context)!.onlineHelpMenuItem),
              onTap: () => handleMenuItemSelection(context, onlineHelp),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.favorite_outline, size: 20),
              title: Text(AppLocalizations.of(context)!.donationMenuItem),
              onTap: () => handleMenuItemSelection(context, donate),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.bug_report_outlined, size: 20),
              title: Text(AppLocalizations.of(context)!.reportIssueMenuItem),
              onTap: () => handleMenuItemSelection(context, reportBug),
            ),
          ],
        ),
      );
  }
}

/// Single column Nextcloud form section: a titleMedium heading followed by
/// label-over-control blocks, spaced on the 4px grid.
Widget _settingsSection(
  BuildContext context,
  String title,
  List<Widget> children,
) {
  return SingleChildScrollView(
    padding: const EdgeInsets.all(NcDimens.baseline * 4),
    child: Align(
      alignment: Alignment.topLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: NcDimens.baseline * 3),
            ...children,
          ],
        ),
      ),
    ),
  );
}
