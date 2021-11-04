import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:provider/provider.dart';

Widget getMenuBar(BuildContext context) {
  return Row(
    children: [
      PopupMenuButton<String>(
        onSelected: (value) => openMenu(context, value),
        itemBuilder: (context) => <PopupMenuEntry<String>>[
          const PopupMenuItem<String>(
            value: 'Settings',
            child: ListTile(
              title: Text('Settings'),
            ),
          ),
        ],
      ),
      Text('NextcloudPasswordClient')
    ],
  );
}

openMenu(BuildContext context, String value) {
  context.read<ViewState>().showSettings();
}
