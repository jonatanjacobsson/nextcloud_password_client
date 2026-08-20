// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/settings_list_items.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';

Widget settingsTopicList(BuildContext context) {
  NcColors nc = context.ncColors;

  SettingsItems selectedItem = context.watch<ViewState>().selectedSettingsItem;

  List<String> settingsItemsList = [
    AppLocalizations.of(context)!.login,
    AppLocalizations.of(context)!.systemMenu,
    AppLocalizations.of(context)!.themes,
    AppLocalizations.of(context)!.about
  ];

  return Expanded(child: ListView.builder(
    padding: const EdgeInsets.all(NcDimens.baseline * 2),
    itemCount: settingsItemsList.length,
    itemBuilder: (BuildContext context, int index) {
      bool selected = selectedItem == SettingsItems.values[index];

      // Nextcloud app-navigation item: 34px row, 8px radius, selected state
      // with primary-light background and a 3px primary stripe at the start.
      return Padding(
        padding: const EdgeInsets.only(bottom: NcDimens.baseline),
        child: Material(
          color: selected ? nc.primaryLight : Colors.transparent,
          borderRadius: BorderRadius.circular(NcDimens.radiusElement),
          child: InkWell(
            borderRadius: BorderRadius.circular(NcDimens.radiusElement),
            hoverColor: selected ? nc.primaryLightHover : nc.backgroundHover,
            onTap: () => context.read<ViewState>().selectedSettingsItem =
                SettingsItems.values[index],
            child: SizedBox(
              height: NcDimens.elementHeight,
              child: Row(
                children: [
                  Container(
                    width: 3,
                    margin: const EdgeInsets.symmetric(
                      vertical: NcDimens.baseline * 2,
                    ),
                    decoration: BoxDecoration(
                      color:
                          selected ? nc.primaryElement : Colors.transparent,
                      borderRadius:
                          BorderRadius.circular(NcDimens.radiusPill),
                    ),
                  ),
                  const SizedBox(width: NcDimens.baseline * 2),
                  Expanded(
                    child: Text(
                      settingsItemsList[index],
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  ),
  );
}
