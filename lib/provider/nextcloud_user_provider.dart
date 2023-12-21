// Dart imports:
import 'dart:async';
import 'dart:convert';

// Package imports:
import 'package:http/http.dart' as http;

// Project imports:
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';

class NextcloudUserProvider {
  static Future<List<List<String>>> retrieveUsers(String nameSearch) async {
    String apiURL = nameSearch.isEmpty ? apiGetUsers : '$apiGetUsers?search=$nameSearch';
    http.Response requestSessionResponse = await HttpUtils().httpGet(apiGetUsers);
    var body = json.decode(requestSessionResponse.body);
    List<List<String>> users = [];
    Map<String,dynamic> users2FromRequest= body;
    
    for ( var user in users2FromRequest.entries ) {
      users.add([user.key, user.value ]);
    }
    return users;
  }

  static void shareWithuser(String password, String user) async{
    HttpUtils().httpPost(apiShareWithUser,body: jsonEncode({'password':password, 'receiver':user})).then((response) => print(response.statusCode));

  }
}
