// Dart imports:
import 'dart:convert';

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/keyboard_shortcuts/add_new_tag.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/widgets/dialogs/password_editing_dialog.dart';
import 'package:nextcloud_password_client/widgets/favorite_button.dart';
import 'package:nextcloud_password_client/widgets/formatted_date.dart';
import 'package:nextcloud_password_client/widgets/single_elements/general_text_input.dart';
import 'package:nextcloud_password_client/widgets/tag_widget.dart';

Widget generalPasswordInformationRow(
    BuildContext context, PasswordViewModel password) {
  NcColors ncColors = context.ncColors;
  String updated = formattedDate(password.updated.toString());
  String label = context
      .read<ConfigViewModel>()
      .keyChain
      .decrypt(password.cseKey, password.label);
  String username = context
      .read<ConfigViewModel>()
      .keyChain
      .decrypt(password.cseKey, password.username);

  return Padding(
    padding: const EdgeInsets.fromLTRB(
        NcDimens.baseline * 3, NcDimens.baseline * 3, NcDimens.baseline * 3, NcDimens.baseline * 2),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (password.favIconString.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(NcDimens.radiusSmall),
                child: Image.memory(
                  base64.decode(password.favIconString),
                  width: 32,
                  height: 32,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: NcDimens.baseline * 2),
            ],
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: ncColors.mainText,
                ),
              ),
            ),
            FavoriteIcon(password),
            IconButton(
              tooltip: AppLocalizations.of(context)!.editPassword,
              onPressed: () async {
                await PasswordEditingDialog.showPasswordEditDialog(context);
              },
              iconSize: 20,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(
                  width: NcDimens.elementHeight,
                  height: NcDimens.elementHeight),
              icon: const Icon(Icons.edit_outlined),
            ),
            IconButton(
              onPressed: () async {
                PasswordListViewModel passwordListViewModel =
                    context.read<PasswordListViewModel>();
                passwordListViewModel.delete(context, password: password);
              },
              tooltip: AppLocalizations.of(context)!.deletePassword,
              iconSize: 20,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(
                  width: NcDimens.elementHeight,
                  height: NcDimens.elementHeight),
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
        Text(
          username,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: NcDimens.fontSizeSmall,
            color: ncColors.textMaxcontrast,
          ),
        ),
        const SizedBox(height: NcDimens.baseline),
        Text(
          updated,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: NcDimens.fontSizeSmall,
            color: ncColors.textMaxcontrast,
          ),
        ),
        const SizedBox(height: NcDimens.baseline * 2),
        if (password.tags.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: NcDimens.baseline * 2),
            child: Wrap(
              spacing: NcDimens.baseline,
              runSpacing: NcDimens.baseline,
              children: [
                for (String tag in password.tags)
                  tagWidget(password, context, tag),
              ],
            ),
          ),
        AddNewTagShortcut(
          onAddNewTagDetected: () {
            password.addTag(context, TextFieldController.tagTextController.text);
            TextFieldController.tagTextController.clear();
          },
          key: const Key('test'),
          child: getGeneralTextInput(
            TextFieldController.tagTextController,
            label: AppLocalizations.of(context)!.addTag,
          ),
        ),
      ],
    ),
  );
}
