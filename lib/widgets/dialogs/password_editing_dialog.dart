// Dart imports:
import 'dart:convert';

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:crypto/crypto.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:nextcloud_password_client/widgets/dropdowns/folder_selection_dropdown.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/widgets/dialogs/password_generator_dialog.dart';
import 'package:nextcloud_password_client/widgets/single_elements/general_text_input.dart';
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';
import 'package:nextcloud_password_client/widgets/single_elements/password_input.dart';
import 'package:simple_markdown_editor/widgets/markdown_form_field.dart';

class PasswordEditingDialog {
  static Future<void> showPasswordEditDialog(BuildContext context) async {
    context.read<ViewState>().inEditMode = true;

    KeyChain keyChain = context.read<ConfigViewModel>().keyChain;

    PasswordViewModel passwordViewModel = context
        .read<PasswordListViewModel>()
        .getPasswordById(context.read<ViewState>().selectedPassword);

    String originalFolderID = passwordViewModel.folder;

    TextFieldController.passwordEditingFieldController.text =
        keyChain.decrypt(passwordViewModel.cseKey, passwordViewModel.password);

    TextFieldController.userNameEditingFieldController.text =
        keyChain.decrypt(passwordViewModel.cseKey, passwordViewModel.username);

    TextFieldController.urlEditingTextFieldController.text =
        keyChain.decrypt(passwordViewModel.cseKey, passwordViewModel.url);

    TextFieldController.passwordNameEditingFieldController.text =
        keyChain.decrypt(passwordViewModel.cseKey, passwordViewModel.label);

    TextFieldController.notesEditingFieldController.text =
        keyChain.decrypt(passwordViewModel.cseKey, passwordViewModel.notes);

    FolderSelectionDropDown folderSelectionDropDown = FolderSelectionDropDown();

    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.editPassword),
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
                      child: MarkdownFormField(
                        controller:
                            TextFieldController.notesEditingFieldController,
                        emojiConvert: true,
                        autoCloseAfterSelectEmoji: false,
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
                passwordViewModel.folder = folderSelectionDropDown.folder.id;
                _save(context, passwordViewModel, originalFolderID);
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
  TextFieldController.passwordEditingFieldController.clear();
  TextFieldController.userNameEditingFieldController.clear();
  TextFieldController.urlEditingTextFieldController.clear();
  TextFieldController.passwordNameEditingFieldController.clear();
  TextFieldController.notesEditingFieldController.clear();
  context.read<ViewState>().inEditMode = false;
  Navigator.of(context).pop();
}

void _save(BuildContext context, PasswordViewModel passwordViewModel,
    String originalFolderID) {
  PasswordViewModel passwordRevision =
      PasswordViewModel.fromModel(passwordViewModel);

  passwordRevision.folder = originalFolderID;

  KeyChain keyChain = context.read<ConfigViewModel>().keyChain;

  // the hash has to be built from the plain text password, not the encrypted one
  passwordViewModel.hash = sha1
      .convert(
          utf8.encode(TextFieldController.passwordEditingFieldController.text))
      .toString();

  passwordViewModel.label = keyChain.encrypt(
      TextFieldController.passwordNameEditingFieldController.text,
      passwordViewModel.cseType,
      passwordViewModel.cseKey);

  passwordViewModel.password = keyChain.encrypt(
      TextFieldController.passwordEditingFieldController.text,
      passwordViewModel.cseType,
      passwordViewModel.cseKey);

  passwordViewModel.username = keyChain.encrypt(
      TextFieldController.userNameEditingFieldController.text,
      passwordViewModel.cseType,
      passwordViewModel.cseKey);

  passwordViewModel.url = keyChain.encrypt(
      TextFieldController.urlEditingTextFieldController.text,
      passwordViewModel.cseType,
      passwordViewModel.cseKey);

  passwordViewModel.notes = keyChain.encrypt(
      TextFieldController.notesEditingFieldController.text,
      passwordViewModel.cseType,
      passwordViewModel.cseKey);

  passwordViewModel.revisionViewModels.add(passwordRevision);
  passwordViewModel.refreshDataModel();
  passwordViewModel.updatePassword(context);

  _closePopUp(context);
}
