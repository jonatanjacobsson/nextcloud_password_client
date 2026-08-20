// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/settings_list_items.dart';
import 'package:nextcloud_password_client/screens/settings_detail_screen.dart';
import 'package:nextcloud_password_client/screens/settings_topic_list.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';

Widget getSettings(BuildContext context) {
  NcColors nc = context.ncColors;

  SettingsItems selectedSetting = context
      .watch<ViewState>()
      .selectedSettingsItem;

  return Column(
    children: [
      // Nextcloud dialog style title row with a tertiary close button.
      Container(
        height: NcDimens.headerHeight,
        padding: const EdgeInsets.only(
          left: NcDimens.baseline * 4,
          right: NcDimens.baseline * 2,
        ),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: nc.border)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                AppLocalizations.of(context)!.settingsMenuItem,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            SizedBox(
              width: NcDimens.elementHeight,
              height: NcDimens.elementHeight,
              child: IconButton(
                padding: EdgeInsets.zero,
                tooltip: AppLocalizations.of(context)!.cancel,
                icon: const Icon(Icons.close),
                onPressed: () {
                  context.read<ViewState>().showPasswordScreen();
                },
              ),
            ),
          ],
        ),
      ),

      // Nextcloud settings layout: fixed app-navigation column + detail form.
      Expanded(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 220,
              decoration: BoxDecoration(
                border: Border(right: BorderSide(color: nc.border)),
              ),
              child: Column(children: [settingsTopicList(context)]),
            ),
            settingsDetailScreen(context, selectedSetting),
          ],
        ),
      ),
    ],
  );
}
