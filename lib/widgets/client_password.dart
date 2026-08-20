// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';

// Project imports:
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/widgets/single_elements/password_input.dart';

Widget clientPassword(BuildContext context) {
  // Stretches to the full width of the surrounding login card.
  return Container(
    margin: const EdgeInsets.symmetric(vertical: NcDimens.baseline * 2),
    width: double.infinity,
    child: PasswordText(TextFieldController.clientPasswordFieldController,
        labelText: AppLocalizations.of(context)!.clientPassword),
  );
}
