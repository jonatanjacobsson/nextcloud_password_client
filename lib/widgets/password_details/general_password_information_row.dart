import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/widgets/formatted_date.dart';
import 'package:nextcloud_password_client/widgets/tag_widget.dart';
import 'package:provider/provider.dart';

import '../favorite_button.dart';

Widget generalPasswordInformationRow(
    BuildContext context, PasswordViewModel password) {
  String updated = formattedDate(password.updated.toString());
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          password.favIconString.isNotEmpty
              ? Image.memory(
                  (base64.decode(password.favIconString)),
                )
              : const SizedBox.shrink(),
          const SizedBox(width: 10),
          Text(
            context
                .read<ConfigViewModel>()
                .keyChain
                .decrypt(password.cseKey, password.label),
          ),
        ],
      ),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FavoriteIcon(password),
          Text(updated),
          const SizedBox(width: 5),
          if (password.tags.isNotEmpty)
            for (String tag in password.tags) tagWidget(context, tag),
          if (password.tags.isEmpty)
            TextButton(
              onPressed: () =>
                  showToast("not yet implemented", context: context),
              child: Text(AppLocalizations.of(context)!.addTag),
            )
        ],
      ),
    ],
  );
}
