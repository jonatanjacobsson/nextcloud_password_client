import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:nextcloud_password_client/enums/themes.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';

part 'config_model.g.dart';

@HiveType(typeId: 0)
class ConfigModel extends ChangeNotifier {
  @HiveField(0)
  String serverURL = '';
  @HiveField(1)
  bool $useLocalCopy = false;
  @HiveField(2)
  bool masterPasswordRequired = false;
  @HiveField(3)
  bool $saveCredentials = false;
  @HiveField(4)
  bool $saveMasterPassword = false;
  @HiveField(5)
  bool loginSucceeded = false;
  @HiveField(6)
  String session = '';
  @HiveField(7)
  KeyChain keyChain = KeyChain.none();
  @HiveField(8)
  Themes $selectedTheme = Themes.dark;

  ConfigModel();

  bool get useLocalCopy => $useLocalCopy;

  bool get saveCredentials => $saveCredentials;

  bool get saveMasterPassword => $saveMasterPassword;

  Themes get selectedTheme => $selectedTheme;

  void refreshFromViewModel(ConfigViewModel viewModel) {
    serverURL = viewModel.serverURL;
    $useLocalCopy = viewModel.useLocalCopy;
    masterPasswordRequired = viewModel.masterPasswordRequired;
    $saveCredentials = viewModel.saveCredentials;
    $saveMasterPassword = viewModel.$saveMasterPassword;
    loginSucceeded = viewModel.loginSucceeded;
    session = viewModel.session;
    keyChain = viewModel.keyChain;
    $selectedTheme = viewModel.selectedTheme;
  }
}
