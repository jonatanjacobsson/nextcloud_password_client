// Project imports:
import 'package:nextcloud_password_client/models/server_config_model.dart';
import 'package:nextcloud_password_client/utils/data_access_layer.dart';

class ServerConfigViewModel extends ServerConfigModel {
  ServerConfigModel _serverConfigModel = ServerConfigModel();
  late DataAccessLayer dataAccessLayer;
  ServerConfigModel get serverConfigModel => _serverConfigModel;
  set serverConfigModel(ServerConfigModel serverConfigModel) {
    _serverConfigModel = serverConfigModel;
    refreshViewModel();
    notifyListeners();
  }

  Future<void> initialize() async {
    loadServerConfig();
    refreshViewModel();
  }

  ServerConfigViewModel();

  void refreshDataModel() {
    _serverConfigModel.userPasswordGeneratorStrength =
        userPasswordGeneratorStrength;
    _serverConfigModel.userPasswordGeneratorNumbers =
        userPasswordGeneratorNumbers;
    _serverConfigModel.userPasswordGeneratorSpecial =
        userPasswordGeneratorSpecial;
    _serverConfigModel.usePasswordSecurityDuplicates =
        usePasswordSecurityDuplicates;
    _serverConfigModel.usePasswordSecurityAge = usePasswordSecurityAge;
    _serverConfigModel.userPasswordSecurityHash = userPasswordSecurityHash;
    _serverConfigModel.useMailSecurity = useMailSecurity;
    _serverConfigModel.userMailShares = userMailShares;
    _serverConfigModel.userNotificationSecurity = userNotificationSecurity;
    _serverConfigModel.userNotificationShares = userNotificationShares;
    _serverConfigModel.userNotificationErrors = userNotificationErrors;
    _serverConfigModel.userNotificationAdmin = userNotificationAdmin;
    _serverConfigModel.userEncryptionSse = userEncryptionSse;
    _serverConfigModel.userEncryptionCse = userEncryptionCse;
    _serverConfigModel.userSharingEditable = userSharingEditable;
    _serverConfigModel.userSharingResharing = userSharingResharing;
    _serverConfigModel.userSessionLifetime = userSessionLifetime;
    _serverConfigModel.serverVersion = serverVersion;
    _serverConfigModel.serverAppVersion = serverAppVersion;
    _serverConfigModel.serverBaseUrl = serverBaseUrl;
    _serverConfigModel.serverBaseUrlWebdav = serverBaseUrlWebdav;
    _serverConfigModel.serverSharingEnabled = serverSharingEnabled;
    _serverConfigModel.serverSharingResharing = serverSharingResharing;
    _serverConfigModel.serverSharingAutocomplete = serverSharingAutocomplete;
    _serverConfigModel.serverSharingTypes = serverSharingTypes;
    _serverConfigModel.serverThemeColorPrimary = serverThemeColorPrimary;
    _serverConfigModel.serverThemeColorText = serverThemeColorText;
    _serverConfigModel.serverThemeColorBackground = serverThemeColorBackground;
    _serverConfigModel.serverThemeBackground = serverThemeBackground;
    _serverConfigModel.serverThemeLogo = serverThemeLogo;
    _serverConfigModel.serverThemeLabel = serverThemeLabel;
    _serverConfigModel.serverThemeAppIcon = serverThemeAppIcon;
    _serverConfigModel.serverThemeFolderIcon = serverThemeFolderIcon;
    _serverConfigModel.serverHandbookUrl = serverHandbookUrl;
    _serverConfigModel.serverPerformance = serverPerformance;
  }

  void refreshViewModel() {
    userPasswordGeneratorStrength =
        _serverConfigModel.userPasswordGeneratorStrength;
    userPasswordGeneratorNumbers =
        _serverConfigModel.userPasswordGeneratorNumbers;
    userPasswordGeneratorSpecial =
        _serverConfigModel.userPasswordGeneratorSpecial;
    usePasswordSecurityDuplicates =
        _serverConfigModel.usePasswordSecurityDuplicates;
    usePasswordSecurityAge = _serverConfigModel.usePasswordSecurityAge;
    userPasswordSecurityHash = _serverConfigModel.userPasswordSecurityHash;
    useMailSecurity = _serverConfigModel.useMailSecurity;
    userMailShares = _serverConfigModel.userMailShares;
    userNotificationSecurity = _serverConfigModel.userNotificationSecurity;
    userNotificationShares = _serverConfigModel.userNotificationShares;
    userNotificationErrors = _serverConfigModel.userNotificationErrors;
    userNotificationAdmin = _serverConfigModel.userNotificationAdmin;
    userEncryptionSse = _serverConfigModel.userEncryptionSse;
    userEncryptionCse = _serverConfigModel.userEncryptionCse;
    userSharingEditable = _serverConfigModel.userSharingEditable;
    userSharingResharing = _serverConfigModel.userSharingResharing;
    userSessionLifetime = _serverConfigModel.userSessionLifetime;
    serverVersion = _serverConfigModel.serverVersion;
    serverAppVersion = _serverConfigModel.serverAppVersion;
    serverBaseUrl = _serverConfigModel.serverBaseUrl;
    serverBaseUrlWebdav = _serverConfigModel.serverBaseUrlWebdav;
    serverSharingEnabled = _serverConfigModel.serverSharingEnabled;
    serverSharingResharing = _serverConfigModel.serverSharingResharing;
    serverSharingAutocomplete = _serverConfigModel.serverSharingAutocomplete;
    serverSharingTypes = _serverConfigModel.serverSharingTypes;
    serverThemeColorPrimary = _serverConfigModel.serverThemeColorPrimary;
    serverThemeColorText = _serverConfigModel.serverThemeColorText;
    serverThemeColorBackground = _serverConfigModel.serverThemeColorBackground;
    serverThemeBackground = _serverConfigModel.serverThemeBackground;
    serverThemeLogo = _serverConfigModel.serverThemeLogo;
    serverThemeLabel = _serverConfigModel.serverThemeLabel;
    serverThemeAppIcon = _serverConfigModel.serverThemeAppIcon;
    serverThemeFolderIcon = _serverConfigModel.serverThemeFolderIcon;
    serverHandbookUrl = _serverConfigModel.serverHandbookUrl;
    serverPerformance = _serverConfigModel.serverPerformance;
  }

  void persistConfig() async {
    refreshDataModel();
    dataAccessLayer.persistServerConfig(_serverConfigModel);
  }

  void loadServerConfig() {
    _serverConfigModel = dataAccessLayer.loadServerConfig()!;
  }

  void handleLogout() {
    _serverConfigModel = ServerConfigModel();
    refreshViewModel();
  }

  ServerConfigViewModel.fromMap(Map<String, dynamic> serverConfig) {
    _serverConfigModel = ServerConfigModel();
    _serverConfigModel.userPasswordGeneratorStrength =
        userPasswordGeneratorStrength =
            serverConfig['user.password.generator.strength'] ??
                userPasswordGeneratorStrength;
    _serverConfigModel.userPasswordGeneratorNumbers =
        userPasswordGeneratorNumbers =
            serverConfig['user.password.generator.numbers'] ??
                userPasswordGeneratorNumbers;
    _serverConfigModel.userPasswordGeneratorSpecial =
        userPasswordGeneratorSpecial =
            serverConfig['user.password.generator.special'] ??
                userPasswordGeneratorSpecial;
    _serverConfigModel.usePasswordSecurityDuplicates =
        usePasswordSecurityDuplicates =
            serverConfig['user.password.security.duplicates'] ??
                usePasswordSecurityDuplicates;
    _serverConfigModel.usePasswordSecurityAge = usePasswordSecurityAge =
        serverConfig['user.password.security.age'] ?? usePasswordSecurityAge;
    _serverConfigModel.usePasswordSecurityAge = usePasswordSecurityAge =
        serverConfig['user.password.security.age'] ?? usePasswordSecurityAge;
    _serverConfigModel.userPasswordSecurityHash = userPasswordSecurityHash =
        serverConfig['user.password.security.hash'] ?? userPasswordSecurityHash;
    _serverConfigModel.useMailSecurity =
        useMailSecurity = serverConfig['user.mail.security'] ?? useMailSecurity;
    _serverConfigModel.userMailShares =
        userMailShares = serverConfig['user.mail.shares'] ?? userMailShares;
    _serverConfigModel.userNotificationSecurity = userNotificationSecurity =
        serverConfig['user.notification.security'] ?? userNotificationSecurity;
    _serverConfigModel.userNotificationShares = userNotificationShares =
        serverConfig['user.notification.shares'] ?? userNotificationShares;
    _serverConfigModel.userNotificationErrors = userNotificationErrors =
        serverConfig['user.notification.errors'] ?? userNotificationErrors;
    _serverConfigModel.userNotificationAdmin = userNotificationAdmin =
        serverConfig['user.notification.admin'] ?? userNotificationAdmin;
    _serverConfigModel.userEncryptionSse = userEncryptionSse =
        serverConfig['user.encryption.sse'] ?? userEncryptionSse;
    _serverConfigModel.userEncryptionCse = userEncryptionCse =
        serverConfig['user.encryption.cse'] ?? userEncryptionCse;
    _serverConfigModel.userSharingEditable = userSharingEditable =
        serverConfig['user.sharing.editable'] ?? userSharingEditable;
    _serverConfigModel.userSharingResharing = userSharingResharing =
        serverConfig['user.sharing.resharing'] ?? userSharingResharing;
    _serverConfigModel.userSessionLifetime = userSessionLifetime =
        serverConfig['user.session.lifetime'] ?? userSessionLifetime;
    _serverConfigModel.serverVersion =
        serverVersion = serverConfig['server.version'] ?? serverVersion;
    _serverConfigModel.serverAppVersion = serverAppVersion =
        serverConfig['server.app.version'] ?? serverAppVersion;
    _serverConfigModel.serverBaseUrl =
        serverBaseUrl = serverConfig['server.baseUrl'] ?? serverBaseUrl;
    _serverConfigModel.serverBaseUrlWebdav = serverBaseUrlWebdav =
        serverConfig['server.baseUrl.webdav'] ?? serverBaseUrlWebdav;
    _serverConfigModel.serverSharingEnabled = serverSharingEnabled =
        serverConfig['server.sharing.enabled'] ?? serverSharingEnabled;
    _serverConfigModel.serverSharingResharing = serverSharingResharing =
        serverConfig['server.sharing.resharing'] ?? serverSharingResharing;
    _serverConfigModel.serverSharingAutocomplete = serverSharingAutocomplete =
        serverConfig['server.sharing.autocomplete'] ??
            serverSharingAutocomplete;
    for (dynamic item in serverConfig['server.sharing.types']) {
      _serverConfigModel.serverSharingTypes.add(item);
      serverSharingTypes.add(item);
    }
    _serverConfigModel.serverThemeColorPrimary = serverThemeColorPrimary =
        serverConfig['server.theme.color.primary'] ?? serverThemeColorPrimary;
    _serverConfigModel.serverThemeColorText = serverThemeColorText =
        serverConfig['server.theme.color.text'] ?? serverThemeColorText;
    _serverConfigModel.serverThemeColorBackground = serverThemeColorBackground =
        serverConfig['server.theme.color.background'] ??
            serverThemeColorBackground;
    _serverConfigModel.serverThemeBackground = serverThemeBackground =
        serverConfig['server.theme.background'] ?? serverThemeBackground;
    _serverConfigModel.serverThemeLogo =
        serverThemeLogo = serverConfig['server.theme.logo'] ?? serverThemeLogo;
    _serverConfigModel.serverThemeLabel = serverThemeLabel =
        serverConfig['server.theme.label'] ?? serverThemeLabel;
    _serverConfigModel.serverThemeAppIcon = serverThemeAppIcon =
        serverConfig['server.theme.app.icon'] ?? serverThemeAppIcon;
    _serverConfigModel.serverThemeFolderIcon = serverThemeFolderIcon =
        serverConfig['server.theme.folder.icon'] ?? serverThemeFolderIcon;
    _serverConfigModel.serverHandbookUrl = serverHandbookUrl =
        serverConfig['server.handbook.url'] ?? serverHandbookUrl;
    _serverConfigModel.serverPerformance = serverPerformance =
        serverConfig['server.performance'] ?? serverPerformance;
  }
}
