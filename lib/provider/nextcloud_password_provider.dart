// Dart imports:
import 'dart:async';
import 'dart:convert';

// Package imports:
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

// Project imports:
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';

class NextcloudPasswordProvider {
  static Future<Map<String, List<PasswordViewModel>>> retrievePasswords(
      BuildContext context) async {
    /*CredentialsViewModel credentialsViewModel =
        context.read<CredentialsViewModel>();
    KeyChain keyChain = context.read<ConfigViewModel>().keyChain;*/
    http.Response passwordSessionResponse = await HttpUtils().httpPost(
        apiGetPasswordList,
        body: jsonEncode({'details': apiGetPasswordListDetail}));

    var body = json.decode(passwordSessionResponse.body);

    Map<String, List<PasswordViewModel>> models = {};

    for (Map<String, dynamic> password in body) {
      PasswordViewModel pvm = PasswordViewModel.fromMap(password);
      // if (pvm.url.isNotEmpty) {
      //   String favIconUrl = apiGetFavIcon.replaceAll(
      //       '{domain}', Uri.parse(keyChain.decrypt(pvm.cseKey, pvm.url)).host);
      //   http.Response favIconResponse = await HttpUtils().httpGetFavIcon(
      //       favIconUrl,
      //       credentialsViewModel.userName,
      //       credentialsViewModel.password);
      //   if (favIconResponse.statusCode == 200) {
      //     pvm.favIconString = base64.encode(favIconResponse.bodyBytes);
      //     pvm.passwordModel.favIconString = pvm.favIconString;
      //   }
      // }
      if (!models.containsKey(pvm.folder)) {
        models[pvm.folder] = [];
      }

      models[pvm.folder]!.add(pvm);
    }

    return models;
  }

  static Future<PasswordViewModel> showPassword(String passwordId) async {
    PasswordViewModel passwordViewModel = PasswordViewModel();

    http.Response response = await HttpUtils().httpPost(
      apiGetPasswordShow,
      body: jsonEncode({
        'id': passwordId,
        'details': apiGetPasswordDetail,
      }),
    );

    if (response.statusCode == 200) {
      passwordViewModel =
          PasswordViewModel.fromMap(json.decode(response.body));
    }

    return passwordViewModel;
  }

  static Future<PasswordViewModel> updatePassword(String passwordBody) async {
    PasswordViewModel passwordViewModel = PasswordViewModel();

    http.Response passwordUpdateResponse = await HttpUtils()
        .httpUpdate(apiPatchPasswordUpdate, body: passwordBody);

    if (passwordUpdateResponse.statusCode == 200) {
      var body = json.decode(passwordUpdateResponse.body);

      passwordViewModel = PasswordViewModel.fromMap(body);
    }

    return passwordViewModel;
  }

  static Future<PasswordViewModel> createPassword(String passwordBody) async {
    PasswordViewModel passwordViewModel = PasswordViewModel();

    http.Response passwordCreateResponse =
        await HttpUtils().httpPost(apiPostPasswordCreate, body: passwordBody);

    if (passwordCreateResponse.statusCode == 201) {
      var body = json.decode(passwordCreateResponse.body);

      passwordViewModel = PasswordViewModel.fromMap(body);
    }

    return passwordViewModel;
  }

  static Future<PasswordViewModel> restorePassword(String passwordBody) async {
    PasswordViewModel passwordViewModel = PasswordViewModel();

    http.Response passwordRestoreResponse = await HttpUtils()
        .httpUpdate(apiPatchPasswordRestore, body: passwordBody);

    if (passwordRestoreResponse.statusCode == 200) {
      var body = json.decode(passwordRestoreResponse.body);

      passwordViewModel = PasswordViewModel.fromMap(body);
    }

    return passwordViewModel;
  }

  static Future<void> deletePassword(String passwordBody) async {
    await HttpUtils().httpDelete(apiPostPasswordDelete, body: passwordBody);
  }
}
