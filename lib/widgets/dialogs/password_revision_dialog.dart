// Flutter imports:
import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';


// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';

class PasswordRevisionDialog {
  static Future<void> showPasswordRevisionDialog(
      BuildContext context, PasswordViewModel passwordRevision) async {
    context.read<ViewState>().inEditMode = false;
    KeyChain keyChain = context.read<ConfigViewModel>().keyChain;

    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.revisionColumn),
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
                        child: _valueField(
                          AppLocalizations.of(context)!.nameColumn,
                          Text(keyChain.decrypt(
                              passwordRevision.cseKey, passwordRevision.label)),
                        ),
                      ),
                      const SizedBox(width: NcDimens.baseline * 3),
                      Expanded(
                        child: _valueField(
                          AppLocalizations.of(context)!.usernameColumn,
                          Text(keyChain.decrypt(passwordRevision.cseKey,
                              passwordRevision.username)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: NcDimens.baseline * 3),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _valueField(
                          AppLocalizations.of(context)!.passwordColumn,
                          Text(keyChain.decrypt(passwordRevision.cseKey,
                              passwordRevision.password)),
                        ),
                      ),
                      const SizedBox(width: NcDimens.baseline * 3),
                      Expanded(
                        child: _valueField(
                          AppLocalizations.of(context)!.urlColumn,
                          Text(keyChain.decrypt(
                              passwordRevision.cseKey, passwordRevision.url)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: NcDimens.baseline * 3),
                  _valueField(
                    AppLocalizations.of(context)!.folder,
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          keyChain.decrypt(
                              passwordRevision.cseKey, passwordRevision.label),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: NcDimens.baseline * 3),
                  _valueField(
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
                          data: TextFieldController.notesFieldController.text,
                        ),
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
                _cancel(context);
              },
            ),
            ElevatedButton(
              child: Text(AppLocalizations.of(context)!.restore),
              onPressed: () {
                _setPasswordReveision(context, passwordRevision.id);
              },
            )
          ],
        );
      },
    );
  }
}

Widget _valueField(String label, Widget value) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      Padding(
        padding: const EdgeInsets.only(bottom: NcDimens.baseline),
        child: Label(label),
      ),
      value,
    ],
  );
}

void _setPasswordReveision(BuildContext context, String revisionID) {
  PasswordViewModel passwordViewModel = context
      .read<PasswordListViewModel>()
      .getPasswordById(context.read<ViewState>().selectedPassword);

  passwordViewModel.restorePassword(context, revisionID);

  Navigator.of(context).pop();
}

void _cancel(BuildContext context) {
  Navigator.of(context).pop();
}
