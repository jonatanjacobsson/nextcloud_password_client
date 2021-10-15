import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/provider/nextcloud_provider.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:provider/provider.dart';

Widget continueButton(BuildContext context) {
  bool _isURLReachable = context.watch<ViewState>().isURLReachable;
  return SizedBox(
    width: 50,
    height: 50,
    child: context.watch<ViewState>().isLoading
        ? const CircularProgressIndicator()
        : FloatingActionButton(
            heroTag: 'continueButton',
            onPressed: _isURLReachable ? () => _continue(context) : null,
            backgroundColor: _isURLReachable ? Colors.blue : Colors.grey,
            child: Text(AppLocalizations.of(context)!.continueText),
          ),
  );
}

void _continue(BuildContext context) async {
  context.read<CredentialsViewModel>().userName =
      TextFieldController.userNameFieldController.text;
  context.read<CredentialsViewModel>().password =
      TextFieldController.passwordFieldController.text;
  context.read<CredentialsViewModel>().clientPassword =
      TextFieldController.clientPasswordFieldController.text;

  await NextcloudProvider.logIntoNextcloud(context);

  if (context.read<ConfigViewModel>().loginSucceeded) {
    NextcloudProvider.handleSuccessfulLogin(context);
  }
}
