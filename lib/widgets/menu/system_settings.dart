// Flutter imports:
import 'package:flutter/material.dart';
import 'package:flutter/src/gestures/events.dart';

// Package imports:
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/menu_constants.dart';
import 'package:nextcloud_password_client/widgets/menu/selection_handler.dart';

class MyPopUpMenu<T> extends PopupMenuButton {
  MyPopUpMenu(
      {required PopupMenuItemBuilder itemBuilder,
      String? tooltip,
      Widget? child})
      : super(itemBuilder: itemBuilder, tooltip: tooltip, child: child);
  late BuildContext context;
  @override
  // TODO: implement onSelected
  PopupMenuItemSelected? get onSelected =>
      (value) => handleMenuItemSelection(context, value);
  void onHover(PointerEvent event, BuildContext context, String value) {
    this.context = context;
    onSelected!(value);
  }
}

Widget getSystemMenu(BuildContext context) {
  //PopupMenuButton mpm =
  return PopupMenuButton<String>(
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
    tooltip: AppLocalizations.of(context)!.systemMenuTooltip,
    child: Text(AppLocalizations.of(context)!.systemMenu),
  );
  /*return MouseRegion(
      onHover: (event) => mpm.onSelected!('Test'),
      child: SizedBox(child: mpm, width: 20, height: 20));*/
}

void _updateLocation(
    PointerHoverEvent event, BuildContext context, String value) {}
