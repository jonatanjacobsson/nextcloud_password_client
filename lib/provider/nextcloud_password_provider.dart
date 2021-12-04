import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';

class NextcloudPasswordProvider {
  static Future<Map<String, List<PasswordViewModel>>> retrievePasswords(
      String url,
      String username,
      String password,
      String session,
      KeyChain keyChain) async {
    Map<String, String> header =
        HttpUtils.getHeaders(username, password, session: session);
    http.Response _passwordSessionResponse = await HttpUtils.httpPost(
        url + apiGetPasswordList, header,
        body: jsonEncode({'details': apiPasswordDetail}));
    var body = json.decode(_passwordSessionResponse.body);
    Map<String, List<PasswordViewModel>> models = {};
    for (Map<String, dynamic> password in body) {
      PasswordViewModel pvm = PasswordViewModel.fromMap(password);
      /* String favIconUrl = url +
          apiGetFavIcon.replaceAll('{domain}',
              Uri.parse(keyChain.decrypt(pvm.cseKey, pvm.url)).host);
      http.Response favIconResponse =
          await HttpUtils.httpGet(favIconUrl, header);
      if (favIconResponse.statusCode == 200) {
        pvm.favIconImage = favIconResponse.bodyBytes;
        pvm.favIconString = base64.encode(pvm.favIconImage!);
      }*/
      if (!models.containsKey(pvm.folder)) {
        models[pvm.folder] = [];
      }
      models[pvm.folder]!.add(pvm);
    }
    return models;
  }
}
