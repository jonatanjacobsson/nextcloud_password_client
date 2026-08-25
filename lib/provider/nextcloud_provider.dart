// Dart imports:
import 'dart:async';

// Flutter imports:
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:nextcloud_password_client/provider/nextcloud_user_provider.dart';
import 'package:nextcloud_password_client/view_models/folder_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/view_models/user_list_view_model.dart';

// Package imports:
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/constants/exception_constants.dart';
import 'package:nextcloud_password_client/exceptions/credentials_exception.dart';
import 'package:nextcloud_password_client/exceptions/general_exception.dart';
import 'package:nextcloud_password_client/exceptions/master_password_exception.dart';
import 'package:nextcloud_password_client/provider/nextcloud_auth_provider.dart';
import 'package:nextcloud_password_client/provider/nextcloud_folder_provider.dart';
import 'package:nextcloud_password_client/provider/nextcloud_password_provider.dart';
import 'package:nextcloud_password_client/provider/nextcloud_server_config_provider.dart';
import 'package:nextcloud_password_client/provider/nextcloud_tag_provider.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/server_config_view_model.dart';
import 'package:nextcloud_password_client/view_models/tag_list_view_model.dart';
import 'package:nextcloud_password_client/widgets/dialogs/master_password_dialog.dart';
import 'package:nextcloud_password_client/widgets/loading_overlay.dart';

class NextcloudProvider {
  static final NextcloudProvider _instance = NextcloudProvider._internal();
  factory NextcloudProvider() => _instance;
  NextcloudProvider._internal();

  String url = '';
  String userName = '';
  String password = '';
  String session = '';
  Timer? timer;
  bool _syncing = false;
  DateTime? _lastVaultSync;

  Future<void> retrieveObjects(BuildContext context, int waitTime) async {
    timer?.cancel();
    timer = null;

    final int interval = waitTime < minRefreshRateInSeconds
        ? minRefreshRateInSeconds
        : waitTime;

    if (waitTime < minRefreshRateInSeconds && context.mounted) {
      context.read<ConfigViewModel>().refreshRateInSeconds = interval;
    }

    if (context.mounted) {
      await refreshVault(context, force: true);
    }

    timer = Timer.periodic(Duration(seconds: interval), (_) async {
      if (_syncing) {
        return;
      }
      await NextcloudAuthProvider().keepSessionAlive();
    });
  }

  Future<void> refreshVault(BuildContext context, {bool force = false}) async {
    if (_syncing) {
      return;
    }
    if (!force && _lastVaultSync != null) {
      final elapsed = DateTime.now().difference(_lastVaultSync!);
      if (elapsed < const Duration(seconds: minRefreshRateInSeconds)) {
        return;
      }
    }
    if (!context.mounted) {
      return;
    }
    _syncing = true;
    try {
      await _syncVault(context);
      _lastVaultSync = DateTime.now();
    } finally {
      _syncing = false;
    }
  }

  Future<void> _syncVault(BuildContext context) async {
      Map<String, List<FolderViewModel>> folderViewModels = context
          .read<FolderListViewModel>()
          .folderViewModels;
      Map<String, List<PasswordViewModel>> passwordViewModels = context
          .read<PasswordListViewModel>()
          .passwordViewModels;

      ConfigViewModel configViewModel = context.read<ConfigViewModel>();
      CredentialsViewModel credentialsViewModel = context
          .read<CredentialsViewModel>();

      url = HttpUtils.normalizeServerUrl(
        configViewModel.serverURL.startsWith('http')
            ? configViewModel.serverURL
            : apiProtocol + configViewModel.serverURL,
      );
      userName = credentialsViewModel.userName;
      password = credentialsViewModel.password;
      session = configViewModel.session;
      HttpUtils().setCredentials(
        url: url,
        username: userName,
        password: password,
      );

      if (((userName.isNotEmpty && password.isNotEmpty) ||
              (folderViewModels.isEmpty && passwordViewModels.isEmpty)) &&
          !context.read<ViewState>().inEditMode) {
        FolderListViewModel folderListViewModel = context
            .read<FolderListViewModel>();

        PasswordListViewModel passwordListViewModel = context
            .read<PasswordListViewModel>();

        ServerConfigViewModel serverConfigViewModel = context
            .read<ServerConfigViewModel>();

        TagListViewModel tagListViewModel = context.read<TagListViewModel>();

        UserListViewModel userListViewModel = context.read<UserListViewModel>();

        if(context.mounted){
          try {
            // One PHP bootstrap at a time. Parallel list calls fight SQLite
            // on the same owncloud.db and each decrypts SSEv1 passwords.
            await receiveServerConfig(serverConfigViewModel);
            await retrieveFolders(folderListViewModel);
            await retrieveTags(tagListViewModel);
            await retrievePasswords(passwordListViewModel, context);
            await retrieveUsers(userListViewModel);
              passwordListViewModel.setPasswordsInitially(context);

            if (context.read<ConfigViewModel>().useLocalCopy) {
              serverConfigViewModel.persistConfig();
              folderListViewModel.persistModel();
              passwordListViewModel.persistModel();
              tagListViewModel.persistModel();
              userListViewModel.persistModel();
            }
          } catch (error) {
            ConfigViewModel configViewModel = context.read<ConfigViewModel>();

            if (configViewModel.loginSucceeded) {
              configViewModel.loginSucceeded = false;

              await handleRelogin(context);

              ViewState viewState = context.read<ViewState>();

              if (!viewState.ignoreMissingCredentials) {
                await logIn(context, false);

                if (viewState.masterPasswordInputError) {
                  return;
                }
              }
            }
          }
        }
      }
  }

  Future<void> retrievePasswords(
    PasswordListViewModel passwordListViewModel,
    BuildContext context,
  ) async {
    passwordListViewModel.updatePasswordViewModels(
      await NextcloudPasswordProvider.retrievePasswords(context),
    );
  }

  Future<void> retrieveUsers(UserListViewModel userListViewModel) async {
    userListViewModel.userViewModels =
        await NextcloudUserProvider.retrieveUsers();
  }

  Future<void> retrieveFolders(FolderListViewModel folderListViewModel) async {
    folderListViewModel.folderViewModels =
        await NextcloudFolderProvider.retrieveFolders();
  }

  Future<void> receiveServerConfig(ServerConfigViewModel serverConfigViewModel) async {
    serverConfigViewModel.serverConfigModel =
        await NextcloudServerConfigProvider.retrieveServerConfig();
  }

  Future<void> retrieveTags(TagListViewModel tagListViewModel) async {
    tagListViewModel.tagViewModels = await NextcloudTagProvider.retrieveTags();
  }

  Future<void> handleRelogin(BuildContext context) async {
    ConfigViewModel configViewModel = context.read<ConfigViewModel>();

    CredentialsViewModel credentialsViewModel = context
        .read<CredentialsViewModel>();

    ViewState viewState = context.read<ViewState>();

    url = HttpUtils.normalizeServerUrl(
      configViewModel.serverURL.startsWith('http')
          ? configViewModel.serverURL
          : apiProtocol + configViewModel.serverURL,
    );
    userName = credentialsViewModel.userName;
    password = credentialsViewModel.password;
    session = configViewModel.session;
    HttpUtils().setCredentials(
      url: url,
      username: userName,
      password: password,
    );
    viewState.isLoggedInInNextcloud = false;
    //viewState.isLoggedInInApp = false;
    //bool ignoreMessage = viewState.ignoreMissingCredentials;

    //while ( !viewState.isLoggedInInApp || ignoreMessage == false ) {
    /*while (false) {
      await CredentialDialog.showCredentialsDialog(context);

      ignoreMessage = viewState.ignoreMissingCredentials;
      userName = credentialsViewModel.userName;
      password = credentialsViewModel.password;
    }*/
  }

  Future<void> logIn(BuildContext context, bool displayLoadingOverlay) async {
    ViewState viewState = context.read<ViewState>();

    if (displayLoadingOverlay) {
      LoadingOverlay.of(context).show();
    }

    NextcloudAuthProvider().context = context;

    if (!viewState.isLoggedInInNextcloud) {
      try {
        await NextcloudAuthProvider().loginIntoNextcloud();
      } catch (loginException) {
        showToast(
          AppLocalizations.of(context)!.loginFlowTimeout,
          duration: const Duration(seconds: 5),
          context: context,
        );

        return;
      }

      handleSuccessfulNextcloudLogin(context);
    }

    while (true) {
      try {
        await NextcloudAuthProvider().handleAppLogin(context);

        handleSuccessfulAppLogin(context);

        if (displayLoadingOverlay) {
          LoadingOverlay.of(context).hide();
        }

        break;
      } catch (error) {
        if (error is GeneralException) {
          GeneralException exception = error;

          if (error.runtimeType == MasterPasswordException) {
            if (exception.errorCode == masterpasswordWrongErrorCode) {
              viewState.masterPasswordInputError = true;
            }

            if (displayLoadingOverlay) {
              LoadingOverlay.of(context).hide();
            }

            await MasterPasswordDialog.showMasterPasswordDialog(context);

            if (displayLoadingOverlay) {
              LoadingOverlay.of(context).show();
            }

            if (!viewState.masterPasswordInputAnswer) {
              if (displayLoadingOverlay) {
                LoadingOverlay.of(context).hide();
              }

              return;
            }
          } else if (error.runtimeType == CredentialsException) {
            if (displayLoadingOverlay) {
              LoadingOverlay.of(context).hide();
            }

            return;
          }
        }
      }
    }
  }

  void handleSuccessfulAppLogin(BuildContext context) {
    ConfigViewModel configViewModel = context.read<ConfigViewModel>();
    configViewModel.loginSucceeded = true;
    configViewModel.persistModel();

    context.read<CredentialsViewModel>().persistModel(
      configViewModel.saveCredentials,
      configViewModel.saveMasterPassword,
    );

    ViewState viewState = context.read<ViewState>();
    viewState.masterPasswordInputError = false;
    viewState.clientPasswordInputError = false;
    viewState.isLoggedInInApp = true;
    viewState.clientAuthenticated = true;
    viewState.persistViewState();
  }

  void handleSuccessfulNextcloudLogin(BuildContext context) {
    ConfigViewModel configViewModel = context.read<ConfigViewModel>();
    configViewModel.persistModel();
    CredentialsViewModel credentialsViewModel = context
        .read<CredentialsViewModel>();
    credentialsViewModel.persistModel(
      configViewModel.saveCredentials,
      configViewModel.saveMasterPassword,
    );
    userName = credentialsViewModel.userName;
    password = credentialsViewModel.password;
    session = configViewModel.session;
    context.read<ViewState>().isLoggedInInNextcloud = true;
    context.read<ViewState>().relogin = false;
  }
}
