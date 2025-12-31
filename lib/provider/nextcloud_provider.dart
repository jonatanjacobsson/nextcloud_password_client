// Dart imports:
// ignore_for_file: use_build_context_synchronously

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
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/server_config_view_model.dart';
import 'package:nextcloud_password_client/view_models/tag_list_view_model.dart';
import 'package:nextcloud_password_client/widgets/dialogs/credential_dialog.dart';
import 'package:nextcloud_password_client/widgets/dialogs/master_password_dialog.dart';
import 'package:nextcloud_password_client/widgets/loading_overlay.dart';

class NextcloudProvider {

  static late String url;
  static late String userName;
  static late String password;
  static late String session;
  static Timer? timer;

  static Future<void> retrieveObjects(
      BuildContext context, int waitTime) async {

    if (timer != null) {
      timer!.cancel();
    }

    timer = Timer.periodic(Duration(seconds: waitTime), (_) async {
      
      Map<String,List<FolderViewModel>> folderViewModels = context.read<FolderListViewModel>().folderViewModels;
      Map<String, List<PasswordViewModel>> passwordViewModels = context.read<PasswordListViewModel>().passwordViewModels;
      
    ConfigViewModel configViewModel = context.read<ConfigViewModel>();
    CredentialsViewModel credentialsViewModel =
        context.read<CredentialsViewModel>();

    url = apiProtocol + configViewModel.serverURL;
    userName = credentialsViewModel.userName;
    password = credentialsViewModel.password;
    session = configViewModel.session;

      if (((userName.isNotEmpty && password.isNotEmpty) ||
           (folderViewModels.isEmpty && passwordViewModels.isEmpty)) &&
          !context.read<ViewState>().inEditMode) {

        FolderListViewModel folderListViewModel =
            context.read<FolderListViewModel>();

        PasswordListViewModel passwordListViewModel =
            context.read<PasswordListViewModel>();

        ServerConfigViewModel serverConfigViewModel =
            context.read<ServerConfigViewModel>();

        TagListViewModel tagListViewModel = context.read<TagListViewModel>();
        
        UserListViewModel userListViewModel =
            context.read<UserListViewModel>();

        try {

          await Future.wait([
            
            receiveServerConfig(serverConfigViewModel),
            retrieveFolders(folderListViewModel),
            retrieveTags(tagListViewModel),
            retrievePasswords(passwordListViewModel, context),
            retrieveUsers(userListViewModel),
            
          ]);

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
            
            if(!viewState.ignoreMissingCredentials){

              await logIn(context, false);

              if (viewState.masterPasswordInputError) {
            
                return;
            
              }

            }
          
          }
        
        }
      
      }
   
    });
  
  }

  static Future<void> retrievePasswords(
    PasswordListViewModel passwordListViewModel, 
    BuildContext context) async {

    passwordListViewModel.passwordViewModels =
        await NextcloudPasswordProvider.retrievePasswords(context);
  
  }

  static Future<void> retrieveUsers(
      UserListViewModel userListViewModel) async {

    userListViewModel.userViewModels =
        await NextcloudUserProvider.retrieveUsers();
  
  }

  static Future<void> retrieveFolders(
      FolderListViewModel folderListViewModel) async {
    folderListViewModel.folderViewModels =
        await NextcloudFolderProvider.retrieveFolders();
  }

  static Future<void> receiveServerConfig(
      ServerConfigViewModel serverConfigViewModel) async {

    serverConfigViewModel.serverConfigModel =
        await NextcloudServerConfigProvider.retrieveServerConfig();

  }

  static Future<void> retrieveTags(TagListViewModel tagListViewModel) async {

    tagListViewModel.tagViewModels = await NextcloudTagProvider.retrieveTags();
 
  }

  static Future<void> handleRelogin(BuildContext context) async {

    ConfigViewModel configViewModel = context.read<ConfigViewModel>();

    CredentialsViewModel credentialsViewModel =
        context.read<CredentialsViewModel>();

    ViewState viewState = context.read<ViewState>();

    url = apiProtocol + configViewModel.serverURL;
    userName = credentialsViewModel.userName;
    password = credentialsViewModel.password;
    session = configViewModel.session;
    viewState.isLoggedInInNextcloud = false;
    //viewState.isLoggedInInApp = false;
    bool ignoreMessage = viewState.ignoreMissingCredentials;
    
    //while ( !viewState.isLoggedInInApp || ignoreMessage == false ) {
while(false){
      await CredentialDialog.showCredentialsDialog(context);

      ignoreMessage = viewState.ignoreMissingCredentials;
      userName = credentialsViewModel.userName;
      password = credentialsViewModel.password;

    }

  }

  static Future<void> logIn(
      BuildContext context, 
      bool displayLoadingOverlay) async {

    ViewState viewState = context.read<ViewState>();

    if (displayLoadingOverlay) {
    
      LoadingOverlay.of(context).show();
    
    }

    NextcloudAuthProvider().context = context;

    if(!viewState.isLoggedInInNextcloud){

      try {

        await NextcloudAuthProvider().loginIntoNextcloud(); 
         
      } catch (loginException) {

          showToast(AppLocalizations.of(context)!.loginFlowTimeout,
            duration: const Duration(seconds: 5), context: context);
      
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

  static void handleSuccessfulAppLogin(BuildContext context) {

    ConfigViewModel configViewModel = context.read<ConfigViewModel>();
    configViewModel.loginSucceeded = true;
    configViewModel.persistModel();
    

    context.read<CredentialsViewModel>().persistModel(
        configViewModel.saveCredentials, 
        configViewModel.saveMasterPassword
      );
    
    ViewState viewState = context.read<ViewState>();
    viewState.masterPasswordInputError = false;
    viewState.clientPasswordInputError = false;
    viewState.isLoggedInInApp = true;
    viewState.clientAuthenticated = true;
    viewState.persistViewState();

  }
  
  static void handleSuccessfulNextcloudLogin(BuildContext context) {
    ConfigViewModel configViewModel = context.read<ConfigViewModel>();
    configViewModel.persistModel();
    CredentialsViewModel credentialsViewModel = context.read<CredentialsViewModel>();
    credentialsViewModel.persistModel(
        configViewModel.saveCredentials, 
        configViewModel.saveMasterPassword
      );
    NextcloudProvider.userName = credentialsViewModel.userName;
    NextcloudProvider.password = credentialsViewModel.password;
    NextcloudProvider.session = configViewModel.session;
    context.read<ViewState>().isLoggedInInNextcloud = true;
    context.read<ViewState>().relogin = false;
  }
  
}
