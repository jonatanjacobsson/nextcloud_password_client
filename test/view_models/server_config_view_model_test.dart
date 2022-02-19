// Package imports:
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

// Project imports:
import 'package:nextcloud_password_client/models/server_config_model.dart';
import 'package:nextcloud_password_client/utils/data_access_layer.dart';
import 'package:nextcloud_password_client/view_models/server_config_view_model.dart';
import 'shared.mocks.dart';

@GenerateMocks([DataAccessLayer])
void main() {
  MockDataAccessLayer dataAccessLayer = MockDataAccessLayer();

  test("fromMap", () {
    ServerConfigViewModel serverConfigViewModel = ServerConfigViewModel();
    serverConfigViewModel.dataAccessLayer = dataAccessLayer;
    serverConfigViewModel.serverThemeBackground = '#000000';
    serverConfigViewModel.serverThemeLogo = 'none';
    serverConfigViewModel.serverThemeLabel = 'Testcloud';
    serverConfigViewModel.serverThemeAppIcon = 'someIcon';
    serverConfigViewModel.serverThemeFolderIcon = 'otherIcon';
    serverConfigViewModel.serverHandbookUrl = 'guide.unit.os';
    serverConfigViewModel.serverPerformance = 1;
    serverConfigViewModel.serverThemeColorPrimary = '#745bca';
    serverConfigViewModel.serverThemeColorText = '#ffffff';
    serverConfigViewModel.serverThemeColorBackground = '#ffffff';
    serverConfigViewModel.userSessionLifetime = 1600;
    serverConfigViewModel.serverVersion = '20220217';
    serverConfigViewModel.serverAppVersion = '2022.02.12';
    serverConfigViewModel.serverBaseUrl = 'test.unit.os';
    serverConfigViewModel.serverBaseUrlWebdav = 'webdav.code.os';
    serverConfigViewModel.serverSharingEnabled = true;
    serverConfigViewModel.serverSharingResharing = false;
    serverConfigViewModel.serverSharingAutocomplete = false;
    serverConfigViewModel.serverSharingTypes = ['user'];
    serverConfigViewModel.userPasswordGeneratorStrength = 1;
    serverConfigViewModel.userPasswordGeneratorNumbers = false;
    serverConfigViewModel.userPasswordGeneratorSpecial = true;
    serverConfigViewModel.usePasswordSecurityDuplicates = true;
    serverConfigViewModel.usePasswordSecurityAge = 2;
    serverConfigViewModel.userPasswordSecurityHash = 60;
    serverConfigViewModel.useMailSecurity = false;
    serverConfigViewModel.userMailShares = false;
    serverConfigViewModel.userNotificationSecurity = true;
    serverConfigViewModel.userNotificationShares = true;
    serverConfigViewModel.userNotificationErrors = true;
    serverConfigViewModel.userNotificationAdmin = true;
    serverConfigViewModel.userEncryptionSse = 1;
    serverConfigViewModel.userEncryptionCse = 1;
    serverConfigViewModel.userSharingEditable = false;
    serverConfigViewModel.userSharingResharing = false;
    ServerConfigViewModel serverConfigView =
        ServerConfigViewModel.fromMap(dataAccessLayer.samples['serverConfig']);
    expect(serverConfigViewModel, serverConfigView);
    serverConfigViewModel.serverSharingAutocomplete = true;
    serverConfigViewModel.userPasswordGeneratorStrength = 1;
    serverConfigViewModel.userPasswordGeneratorNumbers = false;
    serverConfigViewModel.userPasswordGeneratorSpecial = false;
    serverConfigViewModel.usePasswordSecurityDuplicates = true;
    serverConfigViewModel.serverThemeColorBackground = '#ffffff';
    Map<String, dynamic> config = dataAccessLayer.samples['serverConfig'];
    config.remove('user.password.generator.strength');
    config.remove('user.password.generator.numbers');
    config.remove('user.password.generator.special');
    config.remove('user.password.security.duplicates');
    config.remove('server.sharing.autocomplete');
    config.remove('server.theme.color.background');
    serverConfigView =
        ServerConfigViewModel.fromMap(dataAccessLayer.samples['serverConfig']);
    expect(serverConfigViewModel, serverConfigView);
  });
  test('refresh data model', () {
    ServerConfigViewModel serverConfigView = ServerConfigViewModel();
    serverConfigView.serverBaseUrl = 'test.test.org';
    expect(
        serverConfigView.serverBaseUrl ==
            serverConfigView.serverConfigModel.serverBaseUrl,
        false);
    serverConfigView.refreshModel(
        fromModel: serverConfigView,
        toModel: serverConfigView.serverConfigModel);
    expect(serverConfigView.serverBaseUrl,
        serverConfigView.serverConfigModel.serverBaseUrl);
  });

  test('refresh view model', () {
    ServerConfigViewModel serverConfigView = ServerConfigViewModel();
    expect(
        serverConfigView.serverSharingEnabled ==
            serverConfigView.serverConfigModel.serverSharingEnabled,
        true);
    serverConfigView.serverSharingEnabled = false;
    expect(
        serverConfigView.serverSharingEnabled ==
            serverConfigView.serverConfigModel.serverSharingEnabled,
        false);
    serverConfigView.refreshModel(
        fromModel: serverConfigView.serverConfigModel,
        toModel: serverConfigView);
    expect(serverConfigView.serverSharingEnabled,
        serverConfigView.serverConfigModel.serverSharingEnabled);
  });

  test('handle logout', () {
    ServerConfigViewModel serverConfigView = ServerConfigViewModel();
    serverConfigView.serverVersion = '1.2.3';
    expect(
        serverConfigView.serverVersion ==
            serverConfigView.serverConfigModel.serverVersion,
        false);
    serverConfigView.handleLogout();
    expect(serverConfigView.serverVersion,
        serverConfigView.serverConfigModel.serverVersion);
  });
  test('persist config', () {
    ServerConfigViewModel serverConfigView = ServerConfigViewModel();
    serverConfigView.dataAccessLayer = dataAccessLayer;
    serverConfigView.serverConfigModel.serverThemeAppIcon = 'test';
    expect(
        serverConfigView.serverThemeAppIcon ==
            serverConfigView.serverConfigModel.serverThemeAppIcon,
        false);

    when(serverConfigView.persistConfig()).thenAnswer((_) {
      verify(() => dataAccessLayer
          .persistServerConfig(serverConfigView.serverConfigModel)).called(1);
      expect(serverConfigView.serverThemeAppIcon,
          serverConfigView.serverConfigModel.serverThemeAppIcon);
    });
  });
  test('load config', () {
    ServerConfigViewModel serverConfigView = ServerConfigViewModel();

    clearInteractions(dataAccessLayer);
    serverConfigView.dataAccessLayer = dataAccessLayer;
    when(serverConfigView.loadServerConfig()).thenAnswer((_) {
      verify(() => dataAccessLayer.loadConfig()).called(1);
    });
  });

  test('initialize', () {
    ServerConfigViewModel serverConfigView = ServerConfigViewModel();

    clearInteractions(dataAccessLayer);
    serverConfigView.dataAccessLayer = dataAccessLayer;
    when(serverConfigView.initialize()).thenAnswer((_) async {
      verify(() => dataAccessLayer.loadConfig()).called(1);
    });
  });
  test("setServerConfiGModel", () {
    ServerConfigViewModel serverConfigView = ServerConfigViewModel();
    ServerConfigModel serverConfigModel = ServerConfigViewModel();
    serverConfigModel.serverAppVersion = "1234567";
    expect(
        serverConfigView.serverAppVersion != serverConfigModel.serverAppVersion,
        true);
    serverConfigView.serverConfigModel = serverConfigModel;

    expect(serverConfigView.serverAppVersion,
        serverConfigView.serverConfigModel.serverAppVersion);
  });
}
