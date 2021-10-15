import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/constants/exception_constants.dart';
import 'package:nextcloud_password_client/enums/ok_code.dart';
import 'package:nextcloud_password_client/exceptions/credentials_exception.dart';
import 'package:nextcloud_password_client/exceptions/general_exception.dart';
import 'package:nextcloud_password_client/exceptions/master_password_exception.dart';
import 'package:nextcloud_password_client/provider/nextcloud_auth_provider.dart';
import 'package:nextcloud_password_client/provider/nextcloud_folder_provider.dart';
import 'package:nextcloud_password_client/provider/nextcloud_password_provider.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/widgets/dialogues/credential_dialogue.dart';
import 'package:nextcloud_password_client/widgets/dialogues/master_password_dialogue.dart';
import 'package:nextcloud_password_client/widgets/loading_overlay.dart';
import 'package:provider/provider.dart';

class NextcloudProvider {
  static late String url;
  static late String userName;
  static late String password;
  static late String session;
  static Future<void> retrieveObjects(BuildContext context) async {
    Timer.periodic(const Duration(seconds: 10), (_) async {
      if (userName.isNotEmpty && password.isNotEmpty) {
        context.read<FolderListViewModel>().folderViewModels =
            await NextcloudFolderProvider.retrieveFolders(
                url, userName, password, session);
        context.read<PasswordListViewModel>().passwordViewModels =
            await NextcloudPasswordProvider.retrievePasswords(
                url, userName, password, session);
        if (context.read<ConfigViewModel>().useLocalCopy) {
          context.read<FolderListViewModel>().persistFolder();
          context.read<PasswordListViewModel>().persistPasswords();
        }
      }
    });
  }

  static Future<void> handleRelogin(BuildContext context) async {
    url = apiProtocol + context.read<ConfigViewModel>().serverURL;
    userName = context.read<CredentialsViewModel>().userName;
    password = context.read<CredentialsViewModel>().password;
    session = context.read<ConfigViewModel>().session;
    bool ignoreMessage = context.read<ViewState>().ignoreMissingCredentials;
    while ((userName.isEmpty || password.isEmpty) && ignoreMessage == false) {
      await CredentialDialogue.showCredentialsDialogue(context);
      ignoreMessage = context.read<ViewState>().ignoreMissingCredentials;
      userName = context.read<CredentialsViewModel>().userName;
      password = context.read<CredentialsViewModel>().password;
    }
  }

  static Future<void> logIntoNextcloud(BuildContext context) async {
    LoadingOverlay.of(context).show();
    while (true) {
      try {
        await NextcloudAuthProvider().handleLogin(context);
        context.read<ConfigViewModel>().loginSucceeded = true;
        LoadingOverlay.of(context).hide();
        break;
      } catch (e) {
        if (e is GeneralException) {
          GeneralException exception = e;
          if (e.runtimeType == MasterPasswordException) {
            if (exception.errorCode == masterpasswordWrongErrorCode) {
              context.read<ViewState>().masterPasswordInputError = true;
            }
            LoadingOverlay.of(context).hide();
            await MasterPasswordDialogue.showMasterPasswordDialogue(context);
            LoadingOverlay.of(context).show();
            if (context.read<ViewState>().masterPasswordInputAnswer ==
                OKCode.cancel) {
              LoadingOverlay.of(context).hide();
              return;
            }
          } else if (e.runtimeType == CredentialsException) {
            context.read<ViewState>().credentialInputError = true;
            LoadingOverlay.of(context).hide();
            return;
          }
        }
      }
    }
  }

  static void handleSuccessfulLogin(BuildContext context) {
    context.read<ViewState>().credentialInputError = false;
    context.read<ViewState>().masterPasswordInputError = false;
    context.read<ViewState>().clientPasswordInputError = false;
    context.read<ConfigViewModel>().persistConfig();
    context.read<CredentialsViewModel>().persistCredentials(
        context.read<ConfigViewModel>().saveCredentials,
        context.read<ConfigViewModel>().saveMasterPassword);
    context.read<ViewState>().isLoggedIn = true;
    context.read<ViewState>().clientAuthenticated = true;
  }
}
