import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_revision_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:provider/provider.dart';

Widget getPasswordRevisionTab(
    BuildContext context, PasswordViewModel password) {
  KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
  return ListView.builder(
    itemCount: password.revisionViewModels.length,
    itemBuilder: (BuildContext context, int index) {
      PasswordRevisionViewModel passwordRevisionMViewModel =
          password.revisionViewModels.elementAt(index);
      int timestamp = int.parse(keyChain.decrypt(
          passwordRevisionMViewModel.cseKey,
          passwordRevisionMViewModel.created.toString()));
      var date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
      String formattedDate = DateFormat('yyyy-MM-dd – kk:mm').format(date);

      return ListTile(
          //onTap: () => context.read<ViewState>().selectedSettingsItem =
          //passwordViewModel.revisions.elementAt(index),
          title: Text(keyChain.decrypt(passwordRevisionMViewModel.cseKey,
                  passwordRevisionMViewModel.label) +
              formattedDate));
    },
  );
}
