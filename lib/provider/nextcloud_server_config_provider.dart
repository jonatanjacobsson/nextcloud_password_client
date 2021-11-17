import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/models/server_config_model.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';

class NextcloudServerConfigProvider {
  static Future<ServerConfigModel> retrieveServerConfig(
      String url, String username, String password, String session) async {
    http.Response _requestSessionResponse = await HttpUtils.httpGet(
        url + apiGetServerSettingsList,
        HttpUtils.getHeaders(username, password, session: session));
    var body = json.decode(_requestSessionResponse.body);
    return ServerConfigModel.fromMap(body);
  }
}
