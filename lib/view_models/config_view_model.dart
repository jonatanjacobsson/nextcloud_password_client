// Package imports:
import 'package:equatable/equatable.dart';

// Project imports:
import 'package:nextcloud_password_client/enums/themes.dart';
import 'package:nextcloud_password_client/interfaces/view_model_interface.dart';
import 'package:nextcloud_password_client/models/config_model.dart';
import 'package:nextcloud_password_client/utils/data_access_layer.dart';

class ConfigViewModel extends ConfigModel
    with EquatableMixin
    implements ViewModelInterface {
  ConfigModel _configModel = ConfigModel();
  late DataAccessLayer dataAccessLayer;

  @override
  Future<void> initialize() async {
    loadModel();
    refreshViewModel();
  }

  @override
  List<Object?> get props => [
        serverURL,
        $useLocalCopy,
        masterPasswordRequired,
        $saveCredentials,
        $saveMasterPassword,
        loginSucceeded,
        session,
        keyChain,
        $selectedTheme,
        $refreshRateInSeconds,
        $temporaryID,
        _configModel
      ];

  ConfigViewModel();

  int geTemporaryID() {
    $temporaryID += 1;
    persistModel();
    return $temporaryID;
  }

  @override
  Themes get selectedTheme => $selectedTheme;

  @override
  bool get saveCredentials => $saveCredentials;

  @override
  bool get saveMasterPassword => $saveMasterPassword;

  @override
  bool get useLocalCopy => $useLocalCopy;

  ConfigModel get configModel => _configModel;

  @override
  int get refreshRateInSeconds => $refreshRateInSeconds;

  set selectedTheme(Themes theme) {
    $selectedTheme = theme;
    notifyListeners();
  }

  set refreshRateInSeconds(int refreshRate) {
    $refreshRateInSeconds = refreshRate;
    notifyListeners();
  }

  set saveMasterPassword(saveMasterPassword) {
    $saveMasterPassword = saveMasterPassword;
    notifyListeners();
  }

  set useLocalCopy(useLocalCopy) {
    $useLocalCopy = useLocalCopy;
    notifyListeners();
  }

  set saveCredentials(saveCredentials) {
    $saveCredentials = saveCredentials;
    notifyListeners();
  }

  @override
  void refreshDataModel() {
    _configModel.serverURL = serverURL;
    _configModel.$useLocalCopy = $useLocalCopy;
    _configModel.masterPasswordRequired = masterPasswordRequired;
    _configModel.$saveCredentials = $saveCredentials;
    _configModel.$saveMasterPassword = $saveMasterPassword;
    _configModel.loginSucceeded = loginSucceeded;
    _configModel.session = session;
    _configModel.keyChain = keyChain;
    _configModel.$selectedTheme = $selectedTheme;
    _configModel.$refreshRateInSeconds = $refreshRateInSeconds;
  }

  @override
  void refreshViewModel() {
    serverURL = _configModel.serverURL;
    $useLocalCopy = _configModel.$useLocalCopy;
    masterPasswordRequired = _configModel.masterPasswordRequired;
    $saveCredentials = _configModel.saveCredentials;
    $saveMasterPassword = _configModel.$saveMasterPassword;
    loginSucceeded = _configModel.loginSucceeded;
    session = _configModel.session;
    keyChain = _configModel.keyChain;
    $selectedTheme = _configModel.$selectedTheme;
    $refreshRateInSeconds = _configModel.$refreshRateInSeconds;
  }

  @override
  void persistModel([bool firstBool = false, bool secondBool = false]) async {
    refreshDataModel();
    dataAccessLayer.persistConfig(_configModel);
  }

  @override
  void loadModel() {
    _configModel = dataAccessLayer.loadConfig()!;
  }

  @override
  void handleLogout() {
    _configModel = ConfigModel();
    refreshViewModel();
  }
}
