import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';

class NextcloudPasswordProvider {
  static Future<Map<String, List<PasswordViewModel>>> retrievePasswords(
      String url, String username, String password, String session) async {
    http.Response _requestSessionResponse = await HttpUtils.httpPost(
        url + apiGetPasswordList,
        HttpUtils.getHeaders(username, password, session: session),
        body: jsonEncode({'details': apiPasswordDetail}));
    var body = json.decode(_requestSessionResponse.body);
    Map<String, List<PasswordViewModel>> models = {};
    for (Map<String, dynamic> password in body) {
      PasswordViewModel pvm = PasswordViewModel.fromMap(password);
      if (!models.containsKey(pvm.folder)) {
        models[pvm.folder] = [];
      }
      models[pvm.folder]!.add(pvm);
    }
    return models;
  }
}
