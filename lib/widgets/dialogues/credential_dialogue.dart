// Flutter imports:
// ignore_for_file: use_build_context_synchronously

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/provider/nextcloud_provider.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';

class CredentialDialogue {
  static Future<void> showCredentialsDialogue(BuildContext context) async {
    context.read<ViewState>().hideData = true;

    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Label(AppLocalizations.of(context)!.enterCredentials),
          content: 
            Row(
              children: <Widget>[
                Label(AppLocalizations.of(context)!
                    .ignoreMissingCredentials),
              ],
          ),
          actions: <Widget>[
            TextButton(
              child: Text(AppLocalizations.of(context)!.relogin),
              onPressed: () {
                _relogin(context);
              },
            ),
            TextButton(
              child: Text(AppLocalizations.of(context)!.ignore),
              onPressed: () {
                _ignore(context);
              },
            ),
          ],
        );
      },
    );
  }
  
  static void _ignore(BuildContext context) {
    ViewState viewState = context.read<ViewState>();
    viewState.ignoreMissingCredentials = true;
    context.read<ViewState>().hideData = false;
    Navigator.of(context).pop();
  }
}

void _relogin(BuildContext context) async {
    await NextcloudProvider.logIn(context, true);
    ViewState viewState = context.read<ViewState>();
    if (viewState.masterPasswordInputError) {
      return;
    }
  context.read<ViewState>().hideData = false;
  Navigator.of(context).pop();
}
