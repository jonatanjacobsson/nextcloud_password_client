import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:nextcloud_password_client/constants/styled_fonts.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:provider/provider.dart';

Widget localCopyWidgets(BuildContext context) {
  return context.watch<ViewState>().isURLReachable
      ? Column(
          children: <Widget>[
            _localCopyRow(context),
          ],
        )
      : const SizedBox.shrink();
}

Widget _localCopyRow(BuildContext context) {
  return Row(
      children: <Widget>[_localCopyText(context), _localCopyCheckBox(context)]);
}

Widget _localCopyText(BuildContext context) {
  return Text(AppLocalizations.of(context)!.createLocalCopy, style: whiteFont);
}

Widget _localCopyCheckBox(BuildContext context) {
  bool _useLocalCopy = context.watch<ConfigViewModel>().useLocalCopy;
  return Checkbox(
    checkColor: Colors.white,
    value: _useLocalCopy,
    onChanged: (value) {
      context.read<ConfigViewModel>().useLocalCopy = !_useLocalCopy;
    },
  );
}
