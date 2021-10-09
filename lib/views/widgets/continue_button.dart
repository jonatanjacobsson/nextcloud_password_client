import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:nextcloud_password_client/constants/exception_constants.dart';
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/enums/ok_code.dart';
import 'package:nextcloud_password_client/exceptions/credentials_exception.dart';
import 'package:nextcloud_password_client/exceptions/general_exception.dart';
import 'package:nextcloud_password_client/exceptions/master_password_exception.dart';
import 'package:nextcloud_password_client/provider/nextcloud_auth_provider.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/views/widgets/loading_overlay.dart';
import 'package:provider/provider.dart';

import 'master_password_alert.dart';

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

  await _logIntoNextcloud(context);

  if (context.read<ConfigViewModel>().loginSucceeded) {
    _handleSuccessfulLogin(context);
  }
}

void _handleSuccessfulLogin(BuildContext context) {
  context.read<ViewState>().credentialInputError = false;
  context.read<ViewState>().masterPasswordInputError = false;
  context.read<ViewState>().clientPasswordInputError = false;
  context.read<ConfigViewModel>().persistConfig();
  context.read<CredentialsViewModel>().persistCredentials(
      context.read<ConfigViewModel>().saveCredentials,
      context.read<ConfigViewModel>().saveMasterPassword);
  context.read<ViewState>().isLoggedIn = true;
  context.read<ViewState>().clientAuthenticated = true;
}

Future<void> _logIntoNextcloud(BuildContext context) async {
  LoadingOverlay.of(context).show();
  NextcloudAuthProvider nextcloudAuthProvider = NextcloudAuthProvider();
  while (true) {
    try {
      await nextcloudAuthProvider.handleLogin(context);
      context.read<ConfigViewModel>().loginSucceeded = true;
      context.read<ConfigViewModel>().keyChain = nextcloudAuthProvider.keyChain;
      LoadingOverlay.of(context).hide();
      break;
    } catch (e) {
      if (e is GeneralException) {
        GeneralException exception = e;
        if (e.runtimeType == MasterPasswordException) {
          if (exception.errorCode == masterpasswordWrongErrorCode) {
            context.read<ViewState>().masterPasswordInputError = true;
          }
          LoadingOverlay.of(context).hide();
          await MasterPasswordAlert.showMyDialog(context);
          LoadingOverlay.of(context).show();
          if (context.read<ViewState>().masterPasswordInputAnswer ==
              OKCode.cancel) {
            LoadingOverlay.of(context).hide();
            return;
          }
        } else if (e.runtimeType == CredentialsException) {
          context.read<ViewState>().credentialInputError = true;
          LoadingOverlay.of(context).hide();
          return;
        }
      }
    }
  }
}
