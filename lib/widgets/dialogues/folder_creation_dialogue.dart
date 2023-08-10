// Flutter imports:
// ignore_for_file: use_build_context_synchronously

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/widgets/single_elements/general_text_input.dart';

// Project imports:
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';

class FolderCreationDialogue {
  static Future<void> showFolderCreationDialogue(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Label(AppLocalizations.of(context)!.createFolder),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Column(children: <Widget>[
                  Row(
                    children: <Widget>[
                      Label(AppLocalizations.of(context)!.folderName),
                      GeneralTextInput(TextFieldController.folderNameController)
                    ],
                  )
                ]),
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
              child: Text(AppLocalizations.of(context)!.create),
              onPressed: () {
                _createFolder(context);
              },
            ),
          ],
        );
      },
    );
  }
}

void _cancel(BuildContext context) {
  Navigator.of(context).pop();
}

void _createFolder(BuildContext context) async {
  Navigator.of(context).pop();
}
