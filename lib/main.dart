import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_sodium/flutter_sodium.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:nextcloud_password_client/constants/page_config_constants.dart';
import 'package:nextcloud_password_client/constants/persistence_constants.dart';
import 'package:nextcloud_password_client/constants/widget_constants.dart';
import 'package:nextcloud_password_client/enums/themes.dart';
import 'package:nextcloud_password_client/models/config_model.dart';
import 'package:nextcloud_password_client/models/credentials_model.dart';
import 'package:nextcloud_password_client/models/folder_model.dart';
import 'package:nextcloud_password_client/models/password_model.dart';
import 'package:nextcloud_password_client/router/password_router_parser.dart';
import 'package:nextcloud_password_client/router/router_delegate.dart';
import 'package:nextcloud_password_client/utils/data_access_layer.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/utils/theme_utils.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  FlutterError.onError = (FlutterErrorDetails details) async {
    FlutterError.presentError(details);
    if (kReleaseMode) {
      final directory = await getApplicationDocumentsDirectory();

      final path = directory.path + hiveFolder;
      final file = File('$path/log.txt');
      file.writeAsString(details.toString());
    }
  };
  await initializeApp();
  runApp(await myApp());
}

Future<void> initializeApp() async {
  Sodium.init();
  await Hive.initFlutter(hiveFolder);
  Hive.registerAdapter(ConfigModelAdapter());
  Hive.registerAdapter(FolderModelAdapter());
  Hive.registerAdapter(PasswordModelAdapter());
  Hive.registerAdapter(CredentialsModelAdapter());
  Hive.registerAdapter(KeyChainAdapter());
  Hive.registerAdapter(ThemesAdapter());
}

Future<StatelessWidget> myApp() async {
  ConfigViewModel configViewModel = ConfigViewModel();
  ViewState viewState = ViewState();
  FolderListViewModel folderListViewModel = FolderListViewModel();
  PasswordListViewModel passwordListViewModel = PasswordListViewModel();
  CredentialsViewModel credentialsViewModel = CredentialsViewModel();
  await DataAccessLayer.openBoxes();
  await Future.wait([
    configViewModel.initialize(),
    folderListViewModel.initialize(),
    passwordListViewModel.initialize(),
    credentialsViewModel.initialize()
  ]);
  viewState.isLoggedIn =
      viewState.isURLReachable = configViewModel.loginSucceeded;
  final parser = PasswordRouteParser();
  final delegate = PasswordRouterDelegate(viewState);
  configViewModel.loginSucceeded
      ? delegate.setInitialRoutePath(passwordScreenPageConfig)
      : delegate.setInitialRoutePath(loginPageConfig);
  return MultiProvider(
    providers: [
      ChangeNotifierProvider.value(
        value: configViewModel,
      ),
      ChangeNotifierProvider.value(
        value: viewState,
      ),
      ChangeNotifierProvider.value(
        value: folderListViewModel,
      ),
      ChangeNotifierProvider.value(
        value: passwordListViewModel,
      ),
      ChangeNotifierProvider.value(
        value: credentialsViewModel,
      ),
    ],
    builder: (context, _) => MaterialApp.router(
      theme:
          ThemeUtils.getTheme(context.watch<ConfigViewModel>().selectedTheme),
      title: appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerDelegate: delegate,
      routeInformationParser: parser,
    ),
  );
}
