// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:simple_markdown_editor/simple_markdown_editor.dart';

// Project imports:
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/enums/ok_code.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/widgets/single_elements/general_text_input.dart';
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';
import 'package:nextcloud_password_client/widgets/single_elements/password_input.dart';

class PasswordEditingDialogue {
  static Future<void> showPasswordEditDialogue(BuildContext context) async {
    context.read<ViewState>().inEditMode = true;
    KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
    PasswordViewModel passwordViewModel = context
        .read<PasswordListViewModel>()
        .getPasswordById(context.read<ViewState>().selectedPassword);
    TextFieldController.passwordController.text =
        keyChain.decrypt(passwordViewModel.cseKey, passwordViewModel.password);
    TextFieldController.userNameFieldController.text =
        keyChain.decrypt(passwordViewModel.cseKey, passwordViewModel.username);
    TextFieldController.urlTextFieldController.text =
        keyChain.decrypt(passwordViewModel.cseKey, passwordViewModel.url);
    TextFieldController.passwordNameFieldController.text =
        keyChain.decrypt(passwordViewModel.cseKey, passwordViewModel.label);
    FolderViewModel foldrViewModel = context
        .read<FolderListViewModel>()
        .getFolderById(keyChain.decrypt(
            passwordViewModel.cseKey, passwordViewModel.label));
    TextFieldController.notesFieldController.text =
        keyChain.decrypt(passwordViewModel.cseKey, passwordViewModel.notes);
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
                        SizedBox(
                          width: 400,
                          height: 70,
                          child: TextButton(
                            onPressed: () {},
                            child: Label(
                              keyChain.decrypt(
                                  foldrViewModel.cseKey, foldrViewModel.label),
                            ),
                          ),
                        ),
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
              child: Text(AppLocalizations.of(context)!.decline),
              onPressed: () {
                _handleDialogButtonPress(
                    context, passwordViewModel, OKCode.cancel);
              },
            ),
            TextButton(
              child: Text(AppLocalizations.of(context)!.save),
              onPressed: () {
                _handleDialogButtonPress(
                    context, passwordViewModel, OKCode.accept);
              },
            )
          ],
        );
      },
    );
  }
}

void _handleDialogButtonPress(
    BuildContext context, PasswordViewModel passwordViewModel, OKCode okCode) {
  if (okCode == OKCode.accept) {
    KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
    passwordViewModel.label = keyChain.encrypt(
        TextFieldController.passwordNameFieldController.text,
        passwordViewModel.cseType,
        passwordViewModel.cseKey);

    passwordViewModel.password = keyChain.encrypt(
        TextFieldController.passwordFieldController.text,
        passwordViewModel.cseType,
        passwordViewModel.cseKey);

    passwordViewModel.username = keyChain.encrypt(
        TextFieldController.userNameFieldController.text,
        passwordViewModel.cseType,
        passwordViewModel.cseKey);

    passwordViewModel.url = keyChain.encrypt(
        TextFieldController.urlTextFieldController.text,
        passwordViewModel.cseType,
        passwordViewModel.cseKey);

    passwordViewModel.notes = keyChain.encrypt(
        TextFieldController.notesFieldController.text,
        passwordViewModel.cseType,
        passwordViewModel.cseKey);

    passwordViewModel.refreshDataModel(passwordViewModel);
    passwordViewModel.updatePassword(context);
  }
  if (okCode == OKCode.cancel) {}
  context.read<ViewState>().inEditMode = false;
  Navigator.of(context).pop();
}
