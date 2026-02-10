// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:nextcloud_password_client/provider/nextcloud_user_provider.dart';
import 'package:nextcloud_password_client/view_models/password_share_view_model.dart';
import 'package:nextcloud_password_client/view_models/user_list_view_model.dart';

// Project imports:
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';
import 'package:provider/provider.dart';

class DeleteShareWithUserDialog {
  static Future<void> showDeleteShareWithUserDialog(
    BuildContext context,
    PasswordShareViewModel passwordShareViewModel,
  ) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Label(
            AppLocalizations.of(context)!.deleteShareWithUserTitle,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Label(AppLocalizations.of(context)!.deleteShareWithUserDescription + "(" + context.read<UserListViewModel>().getuserById(passwordShareViewModel.receiver).displayName + ")"),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(AppLocalizations.of(context)!.cancel),
              onPressed: () {
                _cancel(context);
              },
            ),
            TextButton(
              child: Text(AppLocalizations.of(context)!.accept),
              onPressed: () {
                _deleteShareWithUser(passwordShareViewModel);
                _cancel(context);
              },
            ),
          ],
        );
      },
    );
  }
}

void _deleteShareWithUser(PasswordShareViewModel passwordShareViewModel) {
  passwordShareViewModel.deleteShare();
}

void _cancel(BuildContext context) {
  Navigator.of(context).pop();
}
