// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';
import 'package:nextcloud_password_client/widgets/single_elements/password_input.dart';

class MasterPasswordDialog {
  static Future<void> showMasterPasswordDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.enterMasterPassword),
          content: SizedBox(
            width: 400,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  PasswordText(
                      TextFieldController.masterPasswordFieldController,
                      labelText:
                          AppLocalizations.of(context)!.enterMasterPassword,
                      errorText:
                          context.read<ViewState>().masterPasswordInputError
                              ? AppLocalizations.of(context)!
                                  .masterPasswordException
                              : null),
                  const SizedBox(height: NcDimens.baseline * 2),
                  Row(
                    children: <Widget>[
                      _SaveCredentialCheckBox(),
                      const SizedBox(width: NcDimens.baseline),
                      Expanded(
                        child: Label(
                            AppLocalizations.of(context)!.saveMasterPassword),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(AppLocalizations.of(context)!.cancel),
              onPressed: () {
                context.read<ViewState>().masterPasswordInputError = true;
                _closePopUp(context, false);
              },
            ),
            ElevatedButton(
              child: Text(AppLocalizations.of(context)!.accept),
              onPressed: () {
                _accept(context);
              },
            )
          ],
        );
      },
    );
  }
}

void _closePopUp(BuildContext context, bool answer) {
  context.read<ViewState>().masterPasswordInputAnswer = answer;
  Navigator.of(context).pop();
}

void _accept(BuildContext context) {
  context.read<CredentialsViewModel>().masterPassword =
      TextFieldController.masterPasswordFieldController.text;

  _closePopUp(context, true);
}

class _SaveCredentialCheckBox extends StatefulWidget {
  @override
  _SaveCredentialCheckBoxState createState() => _SaveCredentialCheckBoxState();
}

class _SaveCredentialCheckBoxState extends State<_SaveCredentialCheckBox> {
  @override
  Widget build(BuildContext context) {
    bool saveMasterPassword =
        context.watch<ConfigViewModel>().saveMasterPassword;

    return Checkbox(
      value: saveMasterPassword,
      onChanged: (value) {
        context.read<ConfigViewModel>().saveMasterPassword =
            !saveMasterPassword;
      },
    );
  }
}
