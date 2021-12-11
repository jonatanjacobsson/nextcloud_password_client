import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/constants/settings_list_items.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:provider/provider.dart';

Widget settingsTopicList(BuildContext context) {
  return ListView.builder(
    itemCount: settingsItemsList.length,
    itemBuilder: (BuildContext context, int index) {
      return ListTile(
        onTap: () => context.read<ViewState>().selectedSettingsItem =
            settingsItems.values[index],
        title: Text(
          settingsItemsList[index],
        ),
      );
    },
  );
}
