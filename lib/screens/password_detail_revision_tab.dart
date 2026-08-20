// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/widgets/dialogs/confirm_password_revision_dialog.dart';
import 'package:nextcloud_password_client/widgets/dialogs/password_revision_dialog.dart';
import 'package:nextcloud_password_client/widgets/formatted_date.dart';

Widget getPasswordRevisionTab(
    BuildContext context, PasswordViewModel password) {
  KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
  NcColors ncColors = context.ncColors;

  return ListView.builder(
    padding: const EdgeInsets.all(NcDimens.baseline * 3),
    itemCount: password.revisionViewModels.length,
    itemBuilder: (BuildContext context, int index) {
      PasswordViewModel passwordRevisionMViewModel =
          password.revisionViewModels.elementAt(index);

      String date = formattedDate(
          passwordRevisionMViewModel.created.toString().toString());

      return ListTile(
        onTap: () async {
          await PasswordRevisionDialog.showPasswordRevisionDialog(
              context, passwordRevisionMViewModel);
        },
        contentPadding:
            const EdgeInsets.symmetric(horizontal: NcDimens.baseline * 2),
        title: Text(
          keyChain.decrypt(
            passwordRevisionMViewModel.cseKey,
            passwordRevisionMViewModel.label,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: NcDimens.fontSize,
            color: ncColors.mainText,
          ),
        ),
        subtitle: Text(
          date,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: NcDimens.fontSizeSmall,
            color: ncColors.textMaxcontrast,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.restore),
          tooltip: AppLocalizations.of(context)!.restore,
          iconSize: 20,
          onPressed: () =>
              ConfirmPasswordrevisionDialog.showConfirmPasswordrevisionDialog(
                  context, passwordRevisionMViewModel.id),
        ),
        leading: const Icon(Icons.history),
      );
    },
  );
}
