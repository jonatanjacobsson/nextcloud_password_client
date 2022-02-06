// Package imports:
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

// Project imports:
import 'package:nextcloud_password_client/enums/themes.dart';
import 'package:nextcloud_password_client/utils/data_access_layer.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'shared_mocks.mocks.dart';

@GenerateMocks([DataAccessLayer])
void main() {
  final configViewModel = ConfigViewModel();
  MockDataAccessLayer dataAccessLayer = MockDataAccessLayer();
  configViewModel.dataAccessLayer = dataAccessLayer;
  test('temporary Id should be incremented', () {
    expect(configViewModel.geTemporaryID(), 1);
    expect(configViewModel.geTemporaryID(), 2);
  });

  test('refresh rate attribute should be changed', () {
    expect(configViewModel.refreshRateInSeconds, 10);
    configViewModel.refreshRateInSeconds = 20;
    expect(configViewModel.refreshRateInSeconds, 20);
  });

  test('save master password attribute should be changed', () {
    expect(configViewModel.saveMasterPassword, false);
    configViewModel.saveMasterPassword = true;
    expect(configViewModel.saveMasterPassword, true);
  });
  test('use local copy attribute should be changed', () {
    expect(configViewModel.useLocalCopy, false);
    configViewModel.useLocalCopy = true;
    expect(configViewModel.useLocalCopy, true);
  });
  test('save credentials attribute should be changed', () {
    expect(configViewModel.saveCredentials, false);
    configViewModel.saveCredentials = true;
    expect(configViewModel.saveCredentials, true);
  });

  test('theme attribute should be changed', () {
    expect(configViewModel.selectedTheme, Themes.nextcloud);
    configViewModel.selectedTheme = Themes.dark;
    expect(configViewModel.selectedTheme, Themes.dark);
  });
  test('refresh data model', () {
    ConfigViewModel cvm = ConfigViewModel();
    cvm.dataAccessLayer = dataAccessLayer;
    cvm.refreshRateInSeconds = 30;
    expect(cvm.refreshRateInSeconds == cvm.configModel.refreshRateInSeconds,
        false);
    cvm.refreshDataModel();
    expect(
        cvm.refreshRateInSeconds == cvm.configModel.refreshRateInSeconds, true);
  });

  test('refresh view model', () {
    ConfigViewModel cvm = ConfigViewModel();
    cvm.dataAccessLayer = dataAccessLayer;
    expect(cvm.loginSucceeded == cvm.configModel.loginSucceeded, true);
    cvm.configModel.loginSucceeded = true;
    expect(cvm.loginSucceeded == cvm.configModel.loginSucceeded, false);
    cvm.refreshViewModel();
    expect(cvm.loginSucceeded == cvm.configModel.loginSucceeded, true);
  });
  test('handle logout', () {
    ConfigViewModel cvm = ConfigViewModel();
    cvm.dataAccessLayer = dataAccessLayer;
    cvm.loginSucceeded = true;
    expect(cvm.loginSucceeded == cvm.configModel.loginSucceeded, false);
    cvm.handleLogout();
    expect(cvm.loginSucceeded == cvm.configModel.loginSucceeded, true);
  });
  test('persist config', () {
    ConfigViewModel cvm = ConfigViewModel();
    cvm.dataAccessLayer = dataAccessLayer;
    cvm.configModel.$refreshRateInSeconds = 30;
    expect(cvm.$refreshRateInSeconds == cvm.configModel.$refreshRateInSeconds,
        false);

    when(cvm.persistModel()).thenAnswer((_) {
      verify(() => dataAccessLayer.persistConfig(cvm.configModel)).called(1);
      expect(cvm.$refreshRateInSeconds == cvm.configModel.$refreshRateInSeconds,
          true);
    });
  });
  test('load config', () {
    ConfigViewModel cvm = ConfigViewModel();
    clearInteractions(dataAccessLayer);
    cvm.dataAccessLayer = dataAccessLayer;
    when(cvm.loadModel()).thenAnswer((_) {
      verify(() => dataAccessLayer.loadConfig()).called(1);
    });
  });

  test('initialize', () {
    ConfigViewModel cvm = ConfigViewModel();
    clearInteractions(dataAccessLayer);
    cvm.dataAccessLayer = dataAccessLayer;
    when(cvm.initialize()).thenAnswer((_) async {
      verify(() => dataAccessLayer.loadConfig()).called(1);
    });
  });
}
