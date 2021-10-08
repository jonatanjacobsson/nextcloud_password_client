import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/provider/nextcloud_password_provider.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:provider/provider.dart';

Widget passwordListScreen(BuildContext context) {
  NextcloudPasswordProvider.retrievePasswords(context);
  List<PasswordViewModel> passwords = context
      .watch<PasswordListViewModel>()
      .getPasswordByFolder(context.read<ViewState>().selectedFolder);
  return context.watch<PasswordListViewModel>().passwordViewModels.isEmpty
      ? const CircularProgressIndicator()
      : ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: passwords.length,
          itemBuilder: (BuildContext context, int index) {
            return SizedBox(
              height: 50,
              child: Center(
                  child: OutlinedButton(
                      onPressed: () => context
                          .read<ViewState>()
                          .selectedPassword = passwords.elementAt(index).id,
                      child: Text(context
                          .read<ConfigViewModel>()
                          .keyChain
                          .decrypt(passwords.elementAt(index).cseKey,
                              passwords.elementAt(index).label)))),
            );
          },
        );
}
