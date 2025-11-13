// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';

Widget savingInput(BuildContext context) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          child: _saveCredentialsRow(context)),
      Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          child: _saveLocalCopyRow(context)),
      Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          child: _saveMasterPasswordRow(context)),
      Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          child: _saveConfigRow(context)),
      Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          child: _saveViewStateRow(context)),
    ], 
  );
}

Widget _saveCredentialsRow(BuildContext context) {
  return Row(
    children: <Widget>[
      Expanded(child: Label(AppLocalizations.of(context)!.saveCredentials)),
      _saveCredentialCheckBox(context)
    ],
  );
}

Widget _saveCredentialCheckBox(BuildContext context) {

  bool saveCredentials = context.watch<ConfigViewModel>().saveCredentials;

  return Checkbox(
    checkColor: Colors.white,
    value: saveCredentials,
    onChanged: (value) {
      context.read<ConfigViewModel>().saveCredentials = !saveCredentials;
    },
  );
}

Widget _saveLocalCopyRow(BuildContext context) {
  return Row(
    children: <Widget>[
      Expanded(child: Label(AppLocalizations.of(context)!.saveLocalCopy)),
      _saveLocalCopyCheckBox(context)
    ],
  );
}

Widget _saveLocalCopyCheckBox(BuildContext context) {

  bool useLocalCopy = context.watch<ConfigViewModel>().useLocalCopy;

  return Checkbox(
    checkColor: Colors.white,
    value: useLocalCopy,
    onChanged: (value) {
      context.read<ConfigViewModel>().useLocalCopy = !useLocalCopy;
    },
  );
}

Widget _saveMasterPasswordRow(BuildContext context) {
  return Row(
    children: <Widget>[
      Expanded(child: Label(AppLocalizations.of(context)!.saveCredentials)),
      _saveMasterPasswordCheckBox(context)
    ],
  );
}

Widget _saveMasterPasswordCheckBox(BuildContext context) {

  bool saveMasterPassword = context.watch<ConfigViewModel>().saveMasterPassword;

  return Checkbox(
    checkColor: Colors.white,
    value: saveMasterPassword,
    onChanged: (value) {
      context.read<ConfigViewModel>().saveMasterPassword = !saveMasterPassword;
    },
  );
}

Widget _saveConfigRow(BuildContext context) {
  return Row(
    children: <Widget>[
      Expanded(child: Label(AppLocalizations.of(context)!.saveLocalCopy)),
      _saveConfigCheckBox(context)
    ],
  );
}

Widget _saveConfigCheckBox(BuildContext context) {

  bool saveConfig = context.watch<ConfigViewModel>().saveConfig;

  return Checkbox(
    checkColor: Colors.white,
    value: saveConfig,
    onChanged: (value) {
      context.read<ConfigViewModel>().saveConfig = !saveConfig;
    },
  );
}

Widget _saveViewStateRow(BuildContext context) {
  return Row(
    children: <Widget>[
      Expanded(child: Label(AppLocalizations.of(context)!.saveCredentials)),
      _saveViewStateCheckBox(context)
    ],
  );
}

Widget _saveViewStateCheckBox(BuildContext context) {

  bool saveViewState = context.watch<ConfigViewModel>().saveViewState;

  return Checkbox(
    checkColor: Colors.white,
    value: saveViewState,
    onChanged: (value) {
      context.read<ConfigViewModel>().saveMasterPassword = !saveViewState;
    },
  );
}