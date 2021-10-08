import 'dart:async';
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:provider/provider.dart';

class NextcloudPasswordProvider {
  NextcloudPasswordProvider();

  static Future<void> retrievePasswords(BuildContext context) async {
    Timer.periodic(const Duration(seconds: 10), (_) async {
      http.Response _requestSessionResponse = await HttpUtils.httpGet(
          apiProtocol +
              context.read<ConfigViewModel>().serverURL +
              apiGetPasswordList,
          HttpUtils.getHeaders(context.read<CredentialsViewModel>().userName,
              context.read<CredentialsViewModel>().password,
              session: context.read<ConfigViewModel>().session));
      var body = json.decode(_requestSessionResponse.body);
      Map<String, List<PasswordViewModel>> models = {};
      for (Map<String, dynamic> password in body) {
        PasswordViewModel pvm = PasswordViewModel.fromMap(password);
        if (!models.containsKey(pvm.folder)) {
          models[pvm.folder] = [];
        }
        models[pvm.folder]!.add(pvm);
      }
      context.read<PasswordListViewModel>().passwordViewModels = models;
      context.read<PasswordListViewModel>().persistPasswords();
    });
  }
}
