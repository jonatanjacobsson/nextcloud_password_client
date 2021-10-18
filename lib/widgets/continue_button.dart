import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/provider/nextcloud_provider.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:provider/provider.dart';

Widget continueButton(BuildContext context) {
  ViewState viewState = context.watch<ViewState>();
  bool _isURLReachable = viewState.isURLReachable;
  return SizedBox(
    width: 50,
    height: 50,
    child: viewState.isLoading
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
  CredentialsViewModel credentialsViewModel =
      context.read<CredentialsViewModel>();
  credentialsViewModel.userName =
      TextFieldController.userNameFieldController.text;
  credentialsViewModel.password =
      TextFieldController.passwordFieldController.text;
  credentialsViewModel.clientPassword =
      TextFieldController.clientPasswordFieldController.text;

  await NextcloudProvider.logIntoNextcloud(context);

  if (context.read<ConfigViewModel>().loginSucceeded) {
    NextcloudProvider.handleSuccessfulLogin(context);
  }
}
