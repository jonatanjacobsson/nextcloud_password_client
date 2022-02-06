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
  ServerConfigViewModel serverConfigViewModel = ServerConfigViewModel();
  DataAccessLayer dataAccessLayer = MockDataAccessLayer();
  serverConfigViewModel.dataAccessLayer = dataAccessLayer;
  test('refresh data model', () {
    ServerConfigViewModel scvm = ServerConfigViewModel();
    scvm.dataAccessLayer = dataAccessLayer;
    scvm.serverBaseUrl = 'test.test.org';
    expect(scvm.serverBaseUrl == scvm.serverConfigModel.serverBaseUrl, false);
    scvm.refreshDataModel();
    expect(scvm.serverBaseUrl == scvm.serverConfigModel.serverBaseUrl, true);
  });

  test('refresh view model', () {
    ServerConfigViewModel scvm = ServerConfigViewModel();
    scvm.dataAccessLayer = dataAccessLayer;
    expect(
        scvm.serverSharingEnabled ==
            scvm.serverConfigModel.serverSharingEnabled,
        true);
    scvm.serverSharingEnabled = false;
    expect(
        scvm.serverSharingEnabled ==
            scvm.serverConfigModel.serverSharingEnabled,
        false);
    scvm.refreshViewModel();
    expect(
        scvm.serverSharingEnabled ==
            scvm.serverConfigModel.serverSharingEnabled,
        true);
  });

  test('handle logout', () {
    ServerConfigViewModel scvm = ServerConfigViewModel();
    scvm.dataAccessLayer = dataAccessLayer;
    scvm.serverVersion = '1.2.3';
    expect(scvm.serverVersion == scvm.serverConfigModel.serverVersion, false);
    scvm.handleLogout();
    expect(scvm.serverVersion == scvm.serverConfigModel.serverVersion, true);
  });
  test('persist config', () {
    ServerConfigViewModel scvm = ServerConfigViewModel();
    scvm.dataAccessLayer = dataAccessLayer;
    scvm.serverConfigModel.serverThemeAppIcon = 'test';
    expect(scvm.serverThemeAppIcon == scvm.serverConfigModel.serverThemeAppIcon,
        false);

    when(scvm.persistConfig()).thenAnswer((_) {
      verify(() => dataAccessLayer.persistServerConfig(scvm.serverConfigModel))
          .called(1);
      expect(
          scvm.serverThemeAppIcon == scvm.serverConfigModel.serverThemeAppIcon,
          true);
    });
  });
  test('load config', () {
    ServerConfigViewModel scvm = ServerConfigViewModel();
    clearInteractions(dataAccessLayer);
    scvm.dataAccessLayer = dataAccessLayer;
    when(scvm.loadServerConfig()).thenAnswer((_) {
      verify(() => dataAccessLayer.loadConfig()).called(1);
    });
  });

  test('initialize', () {
    ServerConfigViewModel scvm = ServerConfigViewModel();
    clearInteractions(dataAccessLayer);
    scvm.dataAccessLayer = dataAccessLayer;
    when(scvm.initialize()).thenAnswer((_) async {
      verify(() => dataAccessLayer.loadConfig()).called(1);
    });
  });
}
