// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';

Widget savingInput(BuildContext context) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      _saveCredentialsRow(context),
      const SizedBox(height: NcDimens.baseline),
      _saveLocalCopyRow(context),
      const SizedBox(height: NcDimens.baseline),
      _saveConfigRow(context),
      const SizedBox(height: NcDimens.baseline),
      _saveViewStateRow(context),
    ],
  );
}

/// Full width 34px Nextcloud row: checkbox first, then the label.
/// Clicking anywhere on the row toggles the checkbox too.
Widget _checkboxRow(
  BuildContext context,
  String label,
  bool value,
  ValueChanged<bool?> onChanged,
) {
  NcColors nc = context.ncColors;

  return Material(
    color: Colors.transparent,
    borderRadius: BorderRadius.circular(NcDimens.radiusElement),
    child: InkWell(
      borderRadius: BorderRadius.circular(NcDimens.radiusElement),
      hoverColor: nc.backgroundHover,
      onTap: () => onChanged(null),
      child: SizedBox(
        height: NcDimens.elementHeight,
        width: double.infinity,
        child: Row(
          children: <Widget>[
            Checkbox(value: value, onChanged: onChanged),
            const SizedBox(width: NcDimens.baseline),
            Expanded(child: Label(label)),
          ],
        ),
      ),
    ),
  );
}

Widget _saveCredentialsRow(BuildContext context) {
  bool saveCredentials = context.watch<ConfigViewModel>().saveCredentials;

  return _checkboxRow(
    context,
    AppLocalizations.of(context)!.saveCredentials,
    saveCredentials,
    (value) {
      context.read<ConfigViewModel>().saveCredentials = !saveCredentials;
    },
  );
}

Widget _saveLocalCopyRow(BuildContext context) {
  bool useLocalCopy = context.watch<ConfigViewModel>().useLocalCopy;

  return _checkboxRow(
    context,
    AppLocalizations.of(context)!.saveLocalCopy,
    useLocalCopy,
    (value) {
      context.read<ConfigViewModel>().useLocalCopy = !useLocalCopy;
    },
  );
}

Widget _saveConfigRow(BuildContext context) {
  bool saveConfig = context.watch<ConfigViewModel>().saveConfig;

  return _checkboxRow(
    context,
    AppLocalizations.of(context)!.saveConfig,
    saveConfig,
    (value) {
      context.read<ConfigViewModel>().saveConfig = !saveConfig;
    },
  );
}

Widget _saveViewStateRow(BuildContext context) {
  bool saveViewState = context.watch<ConfigViewModel>().saveViewState;

  return _checkboxRow(
    context,
    AppLocalizations.of(context)!.saveViewState,
    saveViewState,
    (value) {
      context.read<ConfigViewModel>().saveViewState = !saveViewState;
    },
  );
}
