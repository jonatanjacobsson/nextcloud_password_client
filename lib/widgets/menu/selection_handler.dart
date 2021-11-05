import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/constants/menu_constants.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

void handleMenuItemSelection(BuildContext context, String value) {
  switch (value) {
    case settings:
      context.read<ViewState>().showSettings();
      break;
    case onlineHelp:
      openUrl(context,
          'https://gitlab.com/j0chn/nextcloud-password-client/-/wikis/home');
      break;
    case donate:
      openUrl(context, 'https://buymeacoffee.com/j0chn');
      break;
    case reportBug:
      openUrl(context,
          'https://gitlab.com/j0chn/nextcloud-password-client/-/issues');
      break;
    case about:
  }
}

void openUrl(BuildContext context, String _url) async {
  await canLaunch(_url) ? await launch(_url) : throw 'Could not launch $_url';
}
