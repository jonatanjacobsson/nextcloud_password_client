// Package imports:
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

// Project imports:
import 'package:nextcloud_password_client/utils/data_access_layer.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'shared_mocks.mocks.dart';

@GenerateMocks([DataAccessLayer])
void main() {
  final configViewModel = CredentialsViewModel();
  MockDataAccessLayer dataAccessLayer = MockDataAccessLayer();
  configViewModel.dataAccessLayer = dataAccessLayer;
  test('initialize', () {
    CredentialsViewModel cvm = CredentialsViewModel();
    cvm.dataAccessLayer = dataAccessLayer;
    when(cvm.initialize()).thenAnswer((_) async {
      verify(() => dataAccessLayer.loadConfig()).called(1);
    });
  });

  test('refresh data model', () {
    CredentialsViewModel cvm = CredentialsViewModel();
    cvm.dataAccessLayer = dataAccessLayer;
    cvm.userName = 'testUser';
    expect(cvm.userName == cvm.configModel.userName, false);
    cvm.refreshDataModel();
    expect(cvm.userName == cvm.configModel.userName, true);
  });

  test('refresh view model', () {
    CredentialsViewModel cvm = CredentialsViewModel();
    cvm.dataAccessLayer = dataAccessLayer;
    expect(cvm.clientPassword == cvm.configModel.clientPassword, true);
    cvm.configModel.clientPassword = 'antotherPassword';
    expect(cvm.clientPassword == cvm.configModel.clientPassword, false);
    cvm.refreshViewModel();
    expect(cvm.clientPassword == cvm.configModel.clientPassword, true);
  });

  test('persist credentials', () {
    CredentialsViewModel cvm = CredentialsViewModel();
    cvm.dataAccessLayer = dataAccessLayer;
    cvm.password = 'TestPassword';
    cvm.masterPassword = 'TestMaster';
    expect(cvm.password == cvm.configModel.password, false);
    expect(cvm.masterPassword == cvm.configModel.masterPassword, false);
    when(cvm.persistModel(true, false)).thenAnswer((_) {
      verify(() => dataAccessLayer.persistCredentials(cvm.credentialsModel))
          .called(1);
    });
    expect(cvm.password == cvm.configModel.password, true);
    expect(cvm.masterPassword == cvm.configModel.masterPassword, false);

    cvm.password = 'AnotherPassword';
    cvm.masterPassword = 'AnotherMaster';
    expect(cvm.password == cvm.configModel.password, false);
    expect(cvm.masterPassword == cvm.configModel.masterPassword, false);
    when(cvm.persistModel(false, true)).thenAnswer((_) {
      verify(() => dataAccessLayer.persistCredentials(cvm.credentialsModel))
          .called(1);
    });
    expect(cvm.password == cvm.configModel.password, false);
    expect(cvm.masterPassword == cvm.configModel.masterPassword, true);
  });

  test('load credentials', () {
    CredentialsViewModel cvm = CredentialsViewModel();
    clearInteractions(dataAccessLayer);
    cvm.dataAccessLayer = dataAccessLayer;
    when(cvm.loadModel()).thenAnswer((_) async {
      verify(() => dataAccessLayer.loadConfig()).called(1);
    });
  });

  test('handle logout', () {
    CredentialsViewModel cvm = CredentialsViewModel();
    cvm.dataAccessLayer = dataAccessLayer;
    cvm.masterPassword = 'testValue';
    expect(cvm.masterPassword == cvm.configModel.masterPassword, false);
    cvm.handleLogout();
    expect(cvm.masterPassword == cvm.configModel.masterPassword, true);
  });
}
