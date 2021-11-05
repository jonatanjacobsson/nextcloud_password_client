import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:nextcloud_password_client/constants/menu_constants.dart';
import 'package:nextcloud_password_client/widgets/menu/selection_handler.dart';

Widget getSystemMenu(BuildContext context) {
  return PopupMenuButton<String>(
    tooltip: AppLocalizations.of(context)!.systemMenuTooltip,
    child: Text(AppLocalizations.of(context)!.systemMenu),
    onSelected: (value) => handleMenuItemSelection(context, value),
    itemBuilder: (context) => <PopupMenuEntry<String>>[
      PopupMenuItem<String>(
        value: settings,
        child: ListTile(
          leading: const Icon(Icons.settings),
          title: Text(AppLocalizations.of(context)!.settingsMenuItem),
        ),
      ),
    ],
  );
}
