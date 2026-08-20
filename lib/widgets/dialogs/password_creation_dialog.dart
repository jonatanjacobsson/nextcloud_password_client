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
          scrollable: true,
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Label(AppLocalizations.of(context)!.passwordColumn),
                        SizedBox(
                          width: 400,
                          height: 70,
                          child: Row(
                            children: [
                              Expanded(
                                child: PasswordText(TextFieldController
                                    .passwordEditingFieldController),
                              ),
                              IconButton(
                                tooltip: AppLocalizations.of(context)!
                                    .generatePassword,
                                icon: const Icon(Icons.casino),
                                onPressed: () => PasswordGeneratorDialog
                                    .showPasswordGeneratorDialog(
                                        context,
                                        TextFieldController
                                            .passwordEditingFieldController),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 40,
                          height: 70,
                        ),
                        Label(AppLocalizations.of(context)!.usernameColumn),
                        SizedBox(
                          width: 400,
                          height: 70,
                          child: GeneralTextInput(TextFieldController
                              .userNameEditingFieldController),
                        ),
                      ],
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Label(AppLocalizations.of(context)!.nameColumn),
                        SizedBox(
                          width: 400,
                          height: 70,
                          child: GeneralTextInput(TextFieldController
                              .passwordNameEditingFieldController),
                        ),
                        Label(AppLocalizations.of(context)!.urlColumn),
                        SizedBox(
                          width: 400,
                          height: 70,
                          child: GeneralTextInput(TextFieldController
                              .urlEditingTextFieldController),
                        ),
                        Label(AppLocalizations.of(context)!.folder),
                        folderSelectionDropDown,
                      ],
                    ),
                    Row(
                      children: [
                        SafeArea(
                          child: SizedBox(
                            width: 800,
                            height: 400,
                            child: Container(
                              height: 300,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.black),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: MarkdownBody(
                                onTapLink: (text, href, title) => HttpUtils().openUrl(href!),
                                data:TextFieldController.notesEditingFieldController.text)
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(AppLocalizations.of(context)!.cancel),
              onPressed: () {
                _closePopUp(context);
              },
            ),
            TextButton(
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
