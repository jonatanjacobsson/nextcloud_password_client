import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/constants/settings_list_items.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:provider/provider.dart';

Widget settingsDetailScreen(
    BuildContext context, settingsItems selectedSetting) {
  switch (selectedSetting) {
    case settingsItems.login:
      return TextButton(
        onPressed: () {
          context.read<ConfigViewModel>().logout();
          context.read<CredentialsViewModel>().logout();
          context.read<FolderListViewModel>().logout();
          context.read<PasswordListViewModel>().logout();
          context.read<ViewState>().logout();
        },
        child: Text('logout'),
      );
    case settingsItems.system:
      return Text('system');
    case settingsItems.themes:
      return Text('themes');
    case settingsItems.about:
      return Text('about');
  }
}
