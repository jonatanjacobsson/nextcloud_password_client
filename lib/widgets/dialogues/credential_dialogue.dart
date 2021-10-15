import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/enums/ok_code.dart';
import 'package:nextcloud_password_client/provider/nextcloud_provider.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/widgets/credential_input.dart';
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';
import 'package:provider/provider.dart';

class CredentialDialogue {
  static Future<void> showCredentialsDialogue(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.enterCredentials),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Column(children: <Widget>[
                  credentialInput(context),
                  Row(
                    children: <Widget>[
                      Label(AppLocalizations.of(context)!
                          .ignoreMissingCredentials),
                      _IgnoreMissingCredentialsCheckBox(),
                    ],
                  )
                ]),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Approve'),
              onPressed: () {
                _handleDialogButtonPress(context);
              },
            ),
          ],
        );
      },
    );
  }
}

void _handleDialogButtonPress(BuildContext context) async {
  String userName = TextFieldController.userNameFieldController.text;
  String password = TextFieldController.passwordFieldController.text;
  context.read<CredentialsViewModel>().userName = userName;
  context.read<CredentialsViewModel>().password = password;
  context.read<ViewState>().ignoreMissingCredentials ||
          (userName.isNotEmpty && password.isNotEmpty)
      ? context.read<ViewState>().relogin = false
      : context.read<ViewState>().relogin = true;
  context.read<CredentialsViewModel>().persistCredentials(
      context.read<ConfigViewModel>().saveCredentials,
      context.read<ConfigViewModel>().saveMasterPassword);
  if (userName.isNotEmpty && password.isNotEmpty) {
    await NextcloudProvider.logIntoNextcloud(context);

    if (!context.read<ViewState>().credentialInputError &&
        context.read<ViewState>().masterPasswordInputAnswer == OKCode.accept) {
      NextcloudProvider.handleSuccessfulLogin(context);
      Navigator.of(context).pop();
    }
  }
}

class _IgnoreMissingCredentialsCheckBox extends StatefulWidget {
  @override
  _IgnoreMissingCredentialsCheckBoxState createState() =>
      _IgnoreMissingCredentialsCheckBoxState();
}

class _IgnoreMissingCredentialsCheckBoxState
    extends State<_IgnoreMissingCredentialsCheckBox> {
  @override
  Widget build(BuildContext context) {
    bool _ignoreMissingCredentials =
        context.watch<ViewState>().ignoreMissingCredentials;
    return Checkbox(
      checkColor: Colors.white,
      value: _ignoreMissingCredentials,
      onChanged: (value) {
        context.read<CredentialsViewModel>().userName =
            TextFieldController.userNameFieldController.text;
        context.read<CredentialsViewModel>().password =
            TextFieldController.passwordFieldController.text;
        context.read<ViewState>().ignoreMissingCredentials =
            !_ignoreMissingCredentials;
      },
    );
  }
}
