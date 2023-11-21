// Flutter imports:
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:nextcloud_password_client/widgets/dropdowns/folder_selection_dropdown.dart';
import 'package:provider/provider.dart';
import 'package:simple_markdown_editor/simple_markdown_editor.dart';

// Project imports:
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/widgets/single_elements/general_text_input.dart';
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';
import 'package:nextcloud_password_client/widgets/single_elements/password_input.dart';

class PasswordCreationDialogue {
  static Future<void> showPasswordCreationDialogue(BuildContext context) async {
    context.read<ViewState>().inEditMode = true;
    FolderSelectionDropDown folderSelectionDropDown = FolderSelectionDropDown();
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        TextFieldController.notesFieldController.clear();
        TextFieldController.passwordController.clear();
        TextFieldController.passwordFieldController.clear();
        TextFieldController.passwordNameFieldController.clear();
        TextFieldController.urlTextFieldController.clear();
        TextFieldController.userNameFieldController.clear();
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
                          child: PasswordText(
                              TextFieldController.passwordController),
                        ),
                        const SizedBox(
                          width: 40,
                          height: 70,
                        ),
                        Label(AppLocalizations.of(context)!.usernameColumn),
                        SizedBox(
                          width: 400,
                          height: 70,
                          child: GeneralTextInput(
                              TextFieldController.userNameFieldController),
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
                          child: GeneralTextInput(
                              TextFieldController.passwordNameFieldController),
                        ),
                        Label(AppLocalizations.of(context)!.urlColumn),
                        SizedBox(
                          width: 400,
                          height: 70,
                          child: GeneralTextInput(
                              TextFieldController.urlTextFieldController),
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
                              child: MarkdownFormField(
                                controller:
                                    TextFieldController.notesFieldController,
                                enableToolBar: true,
                                emojiConvert: true,
                                autoCloseAfterSelectEmoji: false,
                              ),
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
                _cancel(context);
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

void _cancel(BuildContext context) {
  context.read<ViewState>().inEditMode = false;
  Navigator.of(context).pop();
}

void _createPassword(BuildContext context, String folder) {
  KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
  PasswordViewModel passwordViewModel = PasswordViewModel();
  passwordViewModel.folder = folder;
  passwordViewModel.label = keyChain.encrypt(
      TextFieldController.passwordNameFieldController.text,
      keyChain.type,
      keyChain.current);

  passwordViewModel.password = keyChain.encrypt(
      TextFieldController.passwordController.text,
      keyChain.type,
      keyChain.current);

  passwordViewModel.username = keyChain.encrypt(
      TextFieldController.userNameFieldController.text,
      keyChain.type,
      keyChain.current);

  passwordViewModel.url = keyChain.encrypt(
      TextFieldController.urlTextFieldController.text,
      keyChain.type,
      keyChain.current);

  passwordViewModel.notes = keyChain.encrypt(
      TextFieldController.notesFieldController.text,
      keyChain.type,
      keyChain.current);
  passwordViewModel.cseKey = keyChain.current;
  passwordViewModel.cseType = keyChain.type;
  final bytes = utf8.encode(passwordViewModel.password); // data being hashed

  final digest = sha1.convert(bytes);
  passwordViewModel.hash = digest.toString();
  passwordViewModel.refreshDataModel(passwordViewModel);
  passwordViewModel.createPassword(context);
  context.read<ViewState>().inEditMode = false;
  Navigator.of(context).pop();
}
