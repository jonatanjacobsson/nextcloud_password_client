// Package imports:
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

// Project imports:
import 'package:nextcloud_password_client/utils/data_access_layer.dart';
import 'package:nextcloud_password_client/view_models/server_config_view_model.dart';
import 'shared_mocks.mocks.dart';

@GenerateMocks([DataAccessLayer])
void main() {
  DataAccessLayer dataAccessLayer = MockDataAccessLayer();
  test('refresh data model', () {
    ServerConfigViewModel serverConfigViewModel = ServerConfigViewModel();
    serverConfigViewModel.dataAccessLayer = dataAccessLayer;
    serverConfigViewModel.serverBaseUrl = 'test.test.org';
    expect(
        serverConfigViewModel.serverBaseUrl ==
            serverConfigViewModel.serverConfigModel.serverBaseUrl,
        false);
    serverConfigViewModel.refreshDataModel();
    expect(serverConfigViewModel.serverBaseUrl,
        serverConfigViewModel.serverConfigModel.serverBaseUrl);
  });

  test('refresh view model', () {
    ServerConfigViewModel serverConfigViewModel = ServerConfigViewModel();
    serverConfigViewModel.dataAccessLayer = dataAccessLayer;
    expect(
        serverConfigViewModel.serverSharingEnabled ==
            serverConfigViewModel.serverConfigModel.serverSharingEnabled,
        true);
    serverConfigViewModel.serverSharingEnabled = false;
    expect(
        serverConfigViewModel.serverSharingEnabled ==
            serverConfigViewModel.serverConfigModel.serverSharingEnabled,
        false);
    serverConfigViewModel.refreshViewModel();
    expect(serverConfigViewModel.serverSharingEnabled,
        serverConfigViewModel.serverConfigModel.serverSharingEnabled);
  });

  test('handle logout', () {
    ServerConfigViewModel serverConfigViewModel = ServerConfigViewModel();
    serverConfigViewModel.dataAccessLayer = dataAccessLayer;
    serverConfigViewModel.serverVersion = '1.2.3';
    expect(
        serverConfigViewModel.serverVersion ==
            serverConfigViewModel.serverConfigModel.serverVersion,
        false);
    serverConfigViewModel.handleLogout();
    expect(serverConfigViewModel.serverVersion,
        serverConfigViewModel.serverConfigModel.serverVersion);
  });
  test('persist config', () {
    ServerConfigViewModel serverConfigViewModel = ServerConfigViewModel();
    serverConfigViewModel.dataAccessLayer = dataAccessLayer;
    serverConfigViewModel.serverConfigModel.serverThemeAppIcon = 'test';
    expect(
        serverConfigViewModel.serverThemeAppIcon ==
            serverConfigViewModel.serverConfigModel.serverThemeAppIcon,
        false);

    when(serverConfigViewModel.persistConfig()).thenAnswer((_) {
      verify(() => dataAccessLayer.persistServerConfig(
          serverConfigViewModel.serverConfigModel)).called(1);
      expect(serverConfigViewModel.serverThemeAppIcon,
          serverConfigViewModel.serverConfigModel.serverThemeAppIcon);
    });
  });
  test('load config', () {
    ServerConfigViewModel serverConfigViewModel = ServerConfigViewModel();

    clearInteractions(dataAccessLayer);
    serverConfigViewModel.dataAccessLayer = dataAccessLayer;
    when(serverConfigViewModel.loadServerConfig()).thenAnswer((_) {
      verify(() => dataAccessLayer.loadConfig()).called(1);
    });
  });

  test('initialize', () {
    ServerConfigViewModel serverConfigViewModel = ServerConfigViewModel();

    clearInteractions(dataAccessLayer);
    serverConfigViewModel.dataAccessLayer = dataAccessLayer;
    when(serverConfigViewModel.initialize()).thenAnswer((_) async {
      verify(() => dataAccessLayer.loadConfig()).called(1);
    });
  });
}
