import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:nextcloud_password_client/constants/page_config_constants.dart';
import 'package:nextcloud_password_client/constants/settings_list_items.dart';
import 'package:nextcloud_password_client/enums/ok_code.dart';
import 'package:nextcloud_password_client/enums/page_state.dart';
import 'package:nextcloud_password_client/router/page_action.dart';
import 'package:nextcloud_password_client/utils/data_access_layer.dart';

import 'http_utils.dart';

part 'view_state.g.dart';

@HiveType(typeId: 6)
class ViewState extends ChangeNotifier {
  bool isURLReachable = false;
  OKCode _masterPasswordInputAnswer = OKCode.cancel;
  bool _isLoading = false;
  bool _isLoggedIn = false;
  bool _clientAuthenticated = false;
  PageAction _currentAction = PageAction(widget: null);
  bool _masterPasswordInputError = false;
  settingsItems _selectedSettingsItem = settingsItems.login;
  bool _clientPasswordInputError = false;
  bool _credentialInputError = false;
  @HiveField(0)
  String _selectedFolder = '';
  @HiveField(1)
  String _selectedPassword = '';
  bool _ignoreMissingCredentials = false;
  bool _relogin = true;
  bool _obscurePassword = true;
  @HiveField(3)
  List<double> folderSplitWeights = [0.3, 0.7];
  @HiveField(4)
  List<double> passwordSplitWeights = [0.7, 0.3];

  ViewState();
  settingsItems get selectedSettingsItem => _selectedSettingsItem;
  bool get obscurePassword => _obscurePassword;
  PageAction get currentAction => _currentAction;
  bool get relogin => _relogin;
  bool get ignoreMissingCredentials => _ignoreMissingCredentials;
  bool get masterPasswordInputError => _masterPasswordInputError;
  bool get clientAuthenticated => _clientAuthenticated;
  bool get clientPasswordInputError => _clientPasswordInputError;
  bool get credentialInputError => _credentialInputError;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _isLoggedIn;
  OKCode get masterPasswordInputAnswer => _masterPasswordInputAnswer;
  String get selectedFolder => _selectedFolder;
  String get selectedPassword => _selectedPassword;

  set selectedSettingsItem(settingsItems selectedSettingsItem) {
    _selectedSettingsItem = selectedSettingsItem;
    notifyListeners();
  }

  set selectedPassword(String passwordID) {
    _selectedPassword = passwordID;
    notifyListeners();
  }

  set relogin(bool relogin) {
    _relogin = relogin;
    notifyListeners();
  }

  set obscurePassword(bool obscure) {
    _obscurePassword = obscure;
    notifyListeners();
  }

  set ignoreMissingCredentials(bool ignore) {
    _ignoreMissingCredentials = ignore;
    notifyListeners();
  }

  set clientAuthenticated(bool authenticated) {
    _clientAuthenticated = authenticated;
    notifyListeners();
  }

  set selectedFolder(String folderID) {
    _selectedFolder = folderID;
    notifyListeners();
  }

  set masterPasswordInputError(bool inputError) {
    _masterPasswordInputError = inputError;
    notifyListeners();
  }

  set clientPasswordInputError(bool inputError) {
    _masterPasswordInputError = inputError;
    notifyListeners();
  }

  set credentialInputError(bool inputError) {
    _credentialInputError = inputError;
    notifyListeners();
  }

  set currentAction(PageAction action) {
    _currentAction = action;
    notifyListeners();
  }

  void resetCurrentAction() {
    _currentAction = PageAction(widget: const SizedBox());
  }

  Future<bool> checkURLreachability(String host) async {
    isURLReachable = (await HttpUtils.checkConn(host))!;
    notifyListeners();
    return isURLReachable;
  }

  set isLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  set masterPasswordInputAnswer(okCode) {
    _masterPasswordInputAnswer = okCode;
    notifyListeners();
  }

  set isLoggedIn(bool loggedIn) {
    _isLoggedIn = loggedIn;
    if (loggedIn) {
      showPasswordScreen();
    } else {
      showLoginScreen();
    }
  }

  void showLoginScreen() {
    _currentAction = PageAction(
      state: PageState.replaceAll,
      page: loginPageConfig,
      widget: const SizedBox(),
    );
    notifyListeners();
  }

  void showPasswordScreen() {
    _currentAction = PageAction(
      state: PageState.replaceAll,
      page: passwordScreenPageConfig,
      widget: const SizedBox(),
    );
    notifyListeners();
  }

  void showSettings() {
    _currentAction = PageAction(
      state: PageState.replaceAll,
      page: settingsPageConfig,
      widget: const SizedBox(),
    );
    notifyListeners();
  }

  void handleAppClosing() {
    DataAccessLayer.persistViewState(this);
    DataAccessLayer.closeBoxes();
  }

  Future<void> initialize() async {
    ViewState vs = DataAccessLayer.loadViewState()!;
    folderSplitWeights = vs.folderSplitWeights;
    passwordSplitWeights = vs.passwordSplitWeights;
  }

  void logout() {
    _clientAuthenticated = false;
    _clientPasswordInputError = false;
    _credentialInputError = false;
    _ignoreMissingCredentials = false;
    _isLoading = false;
    _masterPasswordInputError = false;
    _relogin = false;
    _selectedFolder = '';
    _selectedPassword = '';
    isURLReachable = false;
    isLoggedIn = false;
  }
}
