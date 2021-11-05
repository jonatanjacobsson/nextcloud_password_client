import 'package:bitsdojo_window/bitsdojo_window.dart';
import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/widgets/menu/help_menu.dart';
import 'package:nextcloud_password_client/widgets/menu/system_settings.dart';
import 'package:provider/provider.dart';

Widget getMenuBar(BuildContext context) {
  return Row(
    children: [
      getSystemMenu(context),
      const SizedBox(width: 10),
      getHelpMenu(context),
      const SizedBox(width: 20),
      MoveWindow(child: const Text('NextcloudPasswordClient')),
    ],
  );
}

openMenu(BuildContext context, String value) {
  context.read<ViewState>().showSettings();
}
