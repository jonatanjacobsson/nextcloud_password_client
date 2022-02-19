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
    refreshModel(fromModel: this, toModel: _configModel);
  }

  @override
  void refreshViewModel() {
    refreshModel(fromModel: _configModel, toModel: this);
  }

  refreshModel({required ConfigModel fromModel, required ConfigModel toModel}) {
    toModel.serverURL = fromModel.serverURL;
    toModel.$useLocalCopy = fromModel.$useLocalCopy;
    toModel.masterPasswordRequired = fromModel.masterPasswordRequired;
    toModel.$saveCredentials = fromModel.saveCredentials;
    toModel.$saveMasterPassword = fromModel.$saveMasterPassword;
    toModel.loginSucceeded = fromModel.loginSucceeded;
    toModel.session = fromModel.session;
    toModel.keyChain = fromModel.keyChain;
    toModel.$selectedTheme = fromModel.$selectedTheme;
    toModel.$refreshRateInSeconds = fromModel.$refreshRateInSeconds;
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
