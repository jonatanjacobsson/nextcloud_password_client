import 'package:flutter_test/flutter_test.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';

void main() {
  test('normalizeServerUrl strips trailing slashes and a duplicated protocol',
      () {
    expect(
      HttpUtils.normalizeServerUrl('https://cloud.example.com/'),
      'https://cloud.example.com',
    );
    expect(
      HttpUtils.normalizeServerUrl('https://cloud.example.com///'),
      'https://cloud.example.com',
    );
    expect(
      HttpUtils.normalizeServerUrl('https://https://cloud.example.com/'),
      'https://cloud.example.com',
    );
    expect(
      HttpUtils.normalizeServerUrl('https://cloud.example.com'),
      'https://cloud.example.com',
    );
  });
}
