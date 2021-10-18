import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/widgets/single_elements/general_text_input.dart';
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';
import 'package:nextcloud_password_client/widgets/single_elements/password_input.dart';
import 'package:provider/provider.dart';

Widget credentialInput(BuildContext context) {
  return Row(
    children: [
      _credentialColumn(context),
    ],
  );
}

Widget _credentialColumn(BuildContext context) {
  return Column(
    children: <Widget>[
      _userNameRow(context),
      _passwordRow(context),
      _saveCredentialsRow(context)
    ],
  );
}

Widget _userNameRow(BuildContext context) {
  TextFieldController.userNameFieldController.text =
      context.read<CredentialsViewModel>().userName;
  return Row(
    children: <Widget>[
      Label(AppLocalizations.of(context)!.userName),
      GeneralTextInput(
          TextFieldController.userNameFieldController,
          '',
          '',
          context.watch<ViewState>().credentialInputError
              ? AppLocalizations.of(context)!.credentialInputException
              : null)
    ],
  );
}

Widget _passwordRow(BuildContext context) {
  TextFieldController.passwordFieldController.text =
      context.read<CredentialsViewModel>().password;
  return Row(
    children: <Widget>[
      Label(AppLocalizations.of(context)!.password),
      PasswordText(
          TextFieldController.passwordFieldController,
          '',
          context.read<ViewState>().credentialInputError
              ? AppLocalizations.of(context)!.credentialInputException
              : null),
    ],
  );
}

Widget _saveCredentialsRow(BuildContext context) {
  return Row(
    children: <Widget>[
      Label(AppLocalizations.of(context)!.saveCredentials),
      _saveCredentialCheckBox(context)
    ],
  );
}

Widget _saveCredentialCheckBox(BuildContext context) {
  CredentialsViewModel credentialsViewModel =
      context.read<CredentialsViewModel>();
  bool _saveCredentials = context.watch<ConfigViewModel>().saveCredentials;
  return Checkbox(
    checkColor: Colors.white,
    value: _saveCredentials,
    onChanged: (value) {
      credentialsViewModel.userName =
          TextFieldController.userNameFieldController.text;
      credentialsViewModel.password =
          TextFieldController.passwordFieldController.text;
      context.read<ConfigViewModel>().saveCredentials = !_saveCredentials;
    },
  );
}
