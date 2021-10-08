import 'dart:async';
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_view_model.dart';
import 'package:provider/provider.dart';

class NextcloudFolderProvider {
  NextcloudFolderProvider();

  static Future<void> retrieveFolders(BuildContext context) async {
    Timer.periodic(
      const Duration(seconds: 10),
      (_) async {
        http.Response _requestSessionResponse = await HttpUtils.httpGet(
            apiProtocol +
                context.read<ConfigViewModel>().serverURL +
                apiGetFolderList,
            HttpUtils.getHeaders(context.read<CredentialsViewModel>().userName,
                context.read<CredentialsViewModel>().password,
                session: context.read<ConfigViewModel>().session));
        var body = json.decode(_requestSessionResponse.body);
        Map<String, List<FolderViewModel>> models = {};
        for (Map<String, dynamic> folder in body) {
          FolderViewModel fvm = FolderViewModel.fromMap(folder);
          if (!models.containsKey(fvm.parent)) {
            models[fvm.parent] = [];
          }
          models[fvm.parent]!.add(fvm);
        }
        context.read<FolderListViewModel>().folderViewModels = models;
        context.read<FolderListViewModel>().persistFolder();
      },
    );
  }
}
