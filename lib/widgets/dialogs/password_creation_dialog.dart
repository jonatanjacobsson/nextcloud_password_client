// Flutter imports:
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';
import 'package:nextcloud_password_client/widgets/dropdowns/folder_selection_dropdown.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/widgets/dialogs/password_generator_dialog.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/widgets/single_elements/general_text_input.dart';
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';
import 'package:nextcloud_password_client/widgets/single_elements/password_input.dart';

class PasswordCreationDialog {
  static Future<void> showPasswordCreationDialog(BuildContext context) async {
    context.read<ViewState>().inEditMode = true;
    FolderSelectionDropDown folderSelectionDropDown = FolderSelectionDropDown();

    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.createPassword),
          content: SizedBox(
            width: 600,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _formField(
                          AppLocalizations.of(context)!.nameColumn,
                          GeneralTextInput(TextFieldController
                              .passwordNameEditingFieldController),
                        ),
                      ),
                      const SizedBox(width: NcDimens.baseline * 3),
                      Expanded(
                        child: _formField(
                          AppLocalizations.of(context)!.usernameColumn,
                          GeneralTextInput(TextFieldController
                              .userNameEditingFieldController),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: NcDimens.baseline * 3),
                  _formField(
                    AppLocalizations.of(context)!.passwordColumn,
                    Row(
                      children: [
                        Expanded(
                          child: PasswordText(TextFieldController
                              .passwordEditingFieldController),
                        ),
                        const SizedBox(width: NcDimens.baseline),
                        IconButton(
                          tooltip:
                              AppLocalizations.of(context)!.generatePassword,
                          icon: const Icon(Icons.casino),
                          onPressed: () =>
                              PasswordGeneratorDialog.showPasswordGeneratorDialog(
                                  context,
                                  TextFieldController
                                      .passwordEditingFieldController),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: NcDimens.baseline * 3),
                  _formField(
                    AppLocalizations.of(context)!.urlColumn,
                    GeneralTextInput(
                        TextFieldController.urlEditingTextFieldController),
                  ),
                  const SizedBox(height: NcDimens.baseline * 3),
                  _formField(
                    AppLocalizations.of(context)!.folder,
                    folderSelectionDropDown,
                  ),
                  const SizedBox(height: NcDimens.baseline * 3),
                  _formField(
                    AppLocalizations.of(context)!.notesColumn,
                    Container(
                      height: 200,
                      width: double.infinity,
                      padding: const EdgeInsets.all(NcDimens.baseline * 2),
                      decoration: BoxDecoration(
                        border: Border.all(color: context.ncColors.border),
                        borderRadius:
                            BorderRadius.circular(NcDimens.radiusElement),
                      ),
                      child: SingleChildScrollView(
                        child: MarkdownBody(
                            onTapLink: (text, href, title) =>
                                HttpUtils().openUrl(href!),
                            data: TextFieldController
                                .notesEditingFieldController.text),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(AppLocalizations.of(context)!.cancel),
              onPressed: () {
                _closePopUp(context);
              },
            ),
            ElevatedButton(
              child: Text(AppLocalizations.of(context)!.save),
              onPressed: () {
                _createPassword(context, folderSelectionDropDown.folder.id);
              },
            )
          ],
        );
      },
    );
  }
}

Widget _formField(String label, Widget input) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      Padding(
        padding: const EdgeInsets.only(bottom: NcDimens.baseline),
        child: Label(label),
      ),
      input,
    ],
  );
}

void _closePopUp(BuildContext context) {
  context.read<ViewState>().inEditMode = false;

  TextFieldController.passwordNameEditingFieldController.clear();
  TextFieldController.passwordEditingFieldController.clear();
  TextFieldController.userNameEditingFieldController.clear();
  TextFieldController.urlEditingTextFieldController.clear();
  TextFieldController.notesEditingFieldController.clear();

  Navigator.of(context).pop();
}

void _createPassword(BuildContext context, String folder) {
  KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
  PasswordViewModel passwordViewModel = PasswordViewModel();
  passwordViewModel.folder = folder;

  // the hash has to be built from the plain text password, not the encrypted one
  final bytes =
      utf8.encode(TextFieldController.passwordEditingFieldController.text);
  final digest = sha1.convert(bytes);
  passwordViewModel.hash = digest.toString();
  passwordViewModel.label = keyChain.encrypt(
      TextFieldController.passwordNameEditingFieldController.text,
      keyChain.type,
      keyChain.current);

  passwordViewModel.password = keyChain.encrypt(
      TextFieldController.passwordEditingFieldController.text,
      keyChain.type,
      keyChain.current);

  passwordViewModel.username = keyChain.encrypt(
      TextFieldController.userNameEditingFieldController.text,
      keyChain.type,
      keyChain.current);

  passwordViewModel.url = keyChain.encrypt(
      TextFieldController.urlEditingTextFieldController.text,
      keyChain.type,
      keyChain.current);

  passwordViewModel.notes = keyChain.encrypt(
      TextFieldController.notesEditingFieldController.text,
      keyChain.type,
      keyChain.current);

  passwordViewModel.cseKey = keyChain.current;
  passwordViewModel.cseType = keyChain.type;

  passwordViewModel.refreshDataModel();
  passwordViewModel.createPassword(context);
  _closePopUp(context);
}
