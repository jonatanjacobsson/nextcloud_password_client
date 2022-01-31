// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:nextcloud_password_client/enums/themes.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import '../data_access_mock.dart';

void main() {
  final configViewModel = ConfigViewModel();
  DataAccessMock dataAccessLayer = DataAccessMock();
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
  test('refreshing data model', () {
    ConfigViewModel cvm = configViewModel;
    expect(cvm.refreshRateInSeconds == cvm.configModel.refreshRateInSeconds,
        false);
    cvm.refreshDataModel();
    expect(
        cvm.refreshRateInSeconds == cvm.configModel.refreshRateInSeconds, true);
  });

  test('refreshing view model', () {
    ConfigViewModel cvm = configViewModel;
    expect(cvm.loginSucceeded == cvm.configModel.loginSucceeded, true);
    cvm.configModel.loginSucceeded = true;
    expect(cvm.loginSucceeded == cvm.configModel.loginSucceeded, false);
    cvm.refreshViewModel();
    expect(cvm.loginSucceeded == cvm.configModel.loginSucceeded, true);
  });
}
