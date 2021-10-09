import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/enums/ok_code.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/views/widgets/single_elements/password_input.dart';
import 'package:provider/provider.dart';

class ClientPasswordAlert {
  static Future<void> showClientPasswordDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.enterClientPassword),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Column(children: <Widget>[
                  PasswordText(
                      TextFieldController.clientPasswordFieldController,
                      AppLocalizations.of(context)!.enterClientPassword,
                      context.read<ViewState>().clientPasswordInputError
                          ? AppLocalizations.of(context)!
                              .clientPasswordException
                          : null),
                ]),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Approve'),
              onPressed: () {
                _handleDialogButtonPress(context, OKCode.accept);
              },
            ),
          ],
        );
      },
    );
  }
}

void _handleDialogButtonPress(BuildContext context, okCode) {
  if (context.read<CredentialsViewModel>().clientPassword ==
      TextFieldController.clientPasswordFieldController.text) {
    context.read<ViewState>().clientPasswordInputError = false;
    context.read<ViewState>().clientAuthenticated = true;
    Navigator.of(context).pop();
  } else {
    context.read<ViewState>().clientPasswordInputError = true;
    context.read<ViewState>().clientAuthenticated = false;
  }
}
