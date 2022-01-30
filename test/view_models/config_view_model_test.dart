// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import '../data_access_mock.dart';

void main() {
  test('temporary Id should be incremented', () {
    final configViewModel = ConfigViewModel();
    DataAccessMock dataAccessLayer = DataAccessMock();
    configViewModel.dataAccessLayer = dataAccessLayer;
    expect(configViewModel.geTemporaryID(), 1);
    expect(configViewModel.geTemporaryID(), 2);
    expect(configViewModel.refreshRateInSeconds, 10);
    configViewModel.refreshRateInSeconds = 20;
    expect(configViewModel.refreshRateInSeconds, 20);
  });
}
