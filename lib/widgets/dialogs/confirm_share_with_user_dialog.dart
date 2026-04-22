// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:uuid/uuid.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_share_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/view_models/user_list_view_model.dart';

// Project imports:
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';
import 'package:provider/provider.dart';

class ConfirmShareWithUserDialog {
  static Future<void> showConfirmShareWithUserDialog(
    BuildContext context,
    PasswordViewModel password,
    String userID,
  ) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Label(
            AppLocalizations.of(context)!.sharePasswordWithUserTitle,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Label(AppLocalizations.of(context)!.sharePasswordWithUserDescription + "(" + context.read<UserListViewModel>().getuserById(userID).displayName + ")"),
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
                _shareWithUser(context, password, userID);
                _cancel(context);
              },
            ),
          ],
        );
      },
    );
  }
}

void _shareWithUser(BuildContext context, PasswordViewModel password, String userID) {
  PasswordShareViewModel passwordShareViewModel = PasswordShareViewModel();
  passwordShareViewModel.id = Uuid().v4();
  passwordShareViewModel.receiver = userID;
  passwordShareViewModel.owner = context.read<CredentialsViewModel>().userName;
  passwordShareViewModel.password = password.id;
  passwordShareViewModel.created = passwordShareViewModel.updated = (DateTime.now().microsecondsSinceEpoch / 1000).toInt();
  passwordShareViewModel.refreshDataModel();
  password.shared = true;
  password.shares.add(passwordShareViewModel);
  password.shareViewModels.add(passwordShareViewModel);
  password.refreshDataModel();
  PasswordListViewModel passwordListViewModel = context.read<PasswordListViewModel>();
  passwordListViewModel.notify();
  passwordShareViewModel.createShare(context, password);
}

void _cancel(BuildContext context) {
  Navigator.of(context).pop();
}
