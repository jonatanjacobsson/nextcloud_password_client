// Package imports:
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

// Project imports:
import 'package:nextcloud_password_client/models/server_config_model.dart';
import 'package:nextcloud_password_client/utils/data_access_layer.dart';
import 'package:nextcloud_password_client/view_models/server_config_view_model.dart';
import 'server_config_view_model_test.mocks.dart';

@GenerateMocks([DataAccessLayer])
void main() {
  MockDataAccessLayer dataAccessLayer = MockDataAccessLayer();

  test("fromMap", () {
    ServerConfigViewModel serverConfigViewModel = ServerConfigViewModel(
      dataAccessLayer: dataAccessLayer,
    );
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

    ServerConfigViewModel serverConfigView = ServerConfigViewModel.fromMap({
      'server.theme.background': '#000000',
      'server.theme.logo': 'none',
      'server.theme.label': 'Testcloud',
      'server.theme.icon.app': 'someIcon',
      'server.theme.icon.folder': 'otherIcon',
      'server.handbook.url': 'guide.unit.os',
      'server.performance': 1,
      'server.theme.color.primary': '#745bca',
      'server.theme.color.text': '#ffffff',
      'server.theme.color.background': '#ffffff',
      'user.session.lifetime': 1600,
      'server.version': '20220217',
      'server.apps.passwords.version': '2022.02.12',
      'server.base.url': 'test.unit.os',
      'server.base.url.webdav': 'webdav.code.os',
      'server.sharing.enabled': true,
      'server.sharing.resharing': false,
      'server.sharing.autocomplete': false,
      'server.sharing.types': ['user'],
      'user.password.generator.strength': 1,
      'user.password.generator.numbers': false,
      'user.password.generator.special': true,
      'user.password.security.duplicates': true,
      'user.password.security.age': 2,
      'user.password.security.hash': 60,
      'user.mail.shares': false,
      'user.notification.security': true,
      'user.notification.shares': true,
      'user.notification.errors': true,
      'user.notification.admin': true,
      'user.encryption.sse': 1,
      'user.encryption.cse': 1,
      'user.sharing.editable': false,
      'user.sharing.resharing': false,
    }, dataAccessLayer: dataAccessLayer);
    expect(serverConfigViewModel, serverConfigView);
  });
  test('refresh data model', () {
    ServerConfigViewModel serverConfigView = ServerConfigViewModel(
      dataAccessLayer: dataAccessLayer,
    );
    serverConfigView.serverBaseUrl = 'test.test.org';
    expect(
      serverConfigView.props == serverConfigView.serverConfigModel.props,
      false,
    );
    serverConfigView.refreshModel(
      fromModel: serverConfigView,
      toModel: serverConfigView.serverConfigModel,
    );
    expect(serverConfigView.props, serverConfigView.serverConfigModel.props);
  });

  test('refresh view model', () {
    ServerConfigViewModel serverConfigView = ServerConfigViewModel(
      dataAccessLayer: dataAccessLayer,
    );
    expect(serverConfigView.props, serverConfigView.serverConfigModel.props);
    serverConfigView.serverSharingEnabled = false;
    expect(
      serverConfigView.props == serverConfigView.serverConfigModel.props,
      false,
    );
    serverConfigView.refreshModel(
      fromModel: serverConfigView.serverConfigModel,
      toModel: serverConfigView,
    );
    expect(serverConfigView.props, serverConfigView.serverConfigModel.props);
  });

  test('handle logout', () {
    ServerConfigViewModel serverConfigView = ServerConfigViewModel(
      dataAccessLayer: dataAccessLayer,
    );
    serverConfigView.serverVersion = '1.2.3';
    expect(
      serverConfigView.props == serverConfigView.serverConfigModel.props,
      false,
    );
    serverConfigView.handleLogout();
    expect(serverConfigView.props, serverConfigView.serverConfigModel.props);
  });
  test('persist config', () {
    ServerConfigViewModel serverConfigView = ServerConfigViewModel(
      dataAccessLayer: dataAccessLayer,
    );
    serverConfigView.serverConfigModel.serverThemeAppIcon = 'test';
    expect(
      serverConfigView.props == serverConfigView.serverConfigModel.props,
      false,
    );

    when(serverConfigView.persistConfig()).thenAnswer((_) {
      verify(
        () => dataAccessLayer.persistServerConfig(
          serverConfigView.serverConfigModel,
        ),
      ).called(1);
      expect(serverConfigView.props, serverConfigView.serverConfigModel.props);
    });
  });
  test('load config', () {
    clearInteractions(dataAccessLayer);
    ServerConfigViewModel serverConfigView = ServerConfigViewModel(
      dataAccessLayer: dataAccessLayer,
    );
    when(serverConfigView.loadServerConfig()).thenAnswer((_) {
      verify(() => dataAccessLayer.loadConfig()).called(1);
    });
  });

  test('initialize', () {
    clearInteractions(dataAccessLayer);
    ServerConfigViewModel serverConfigView = ServerConfigViewModel(
      dataAccessLayer: dataAccessLayer,
    );
    when(serverConfigView.initialize()).thenAnswer((_) async {
      verify(() => dataAccessLayer.loadConfig()).called(1);
    });
  });
  test("setServerConfiGModel", () {
    ServerConfigViewModel serverConfigView = ServerConfigViewModel(
      dataAccessLayer: dataAccessLayer,
    );
    ServerConfigModel serverConfigModel = ServerConfigViewModel(
      dataAccessLayer: dataAccessLayer,
    );
    serverConfigModel.serverAppVersion = "1234567";
    expect(serverConfigView.props != serverConfigModel.props, true);
    serverConfigView.serverConfigModel = serverConfigModel;

    expect(serverConfigView.props, serverConfigView.serverConfigModel.props);
  });
}
