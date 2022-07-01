// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';

// Project imports:
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';

class ConfirmPasswordrevisionDialouge {
  static Future<void> showConfirmPasswordrevisionDialouge(
      BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          scrollable: true,
          title: Label(
            AppLocalizations.of(context)!.confirmRevisionTitle,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Label(
                  AppLocalizations.of(context)!.confirmRevisionText,
                ),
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
              child: Text(AppLocalizations.of(context)!.restore),
              onPressed: () {
                _setPasswordReveision(context);
              },
            )
          ],
        );
      },
    );
  }
}

void _setPasswordReveision(BuildContext context) {
  showToast("not yet implemented", context: context);
}

void _cancel(BuildContext context) {
  Navigator.of(context).pop();
}
