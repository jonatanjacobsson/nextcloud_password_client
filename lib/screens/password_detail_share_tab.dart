import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_share_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:provider/provider.dart';

Widget getPasswordShareTab(BuildContext context, PasswordViewModel password) {
  KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
  return Column(
    children: [
      /*SizedBox(
        width: 100,
        height: 50,
        child: GeneralTextInput(TextFieldController.searchUserTextController,
            'benutzer suchen', '', ''),
      ),*/
      ListView.builder(
        itemCount: password.shareViewModels.length,
        itemBuilder: (BuildContext context, int index) {
          PasswordShareViewModel passwordShareViewModel =
              password.shareViewModels.elementAt(index);
          return ListTile(
            //onTap: () => context.read<ViewState>().selectedSettingsItem =
            //passwordViewModel.revisions.elementAt(index),
            title: Text(
              passwordShareViewModel.receiver['name'],
            ),
          );
        },
      ),
    ],
  );
}
