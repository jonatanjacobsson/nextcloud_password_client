// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/widgets/navigation_tree.dart';

Widget passwordFolderScreen(BuildContext context) {
  CredentialsViewModel credentialsViewModel =
      context.read<CredentialsViewModel>();
  return context.watch<PasswordListViewModel>().passwordViewModels.isEmpty ||
          ((credentialsViewModel.userName.isEmpty ||
                  credentialsViewModel.password.isEmpty) &&
              !context.watch<ViewState>().ignoreMissingCredentials)
      ? const CircularProgressIndicator()
      : createTree(context);
}
