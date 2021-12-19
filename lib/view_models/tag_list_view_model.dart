import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/models/tag_model.dart';
import 'package:nextcloud_password_client/utils/data_access_layer.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/view_models/tag_view_model.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'config_view_model.dart';
import 'credentials_view_model.dart';

class TagListViewModel extends ChangeNotifier {
  List<TagViewModel> _tagViewModels = [];

  TagListViewModel();

  List<TagViewModel> get tagViewModels => _tagViewModels;

  set tagViewModels(List<TagViewModel> tagViewModels) {
    _tagViewModels = tagViewModels;
    notifyListeners();
  }

  Future<void> initialize() async {
    loadTags();
  }

  void loadTags() {
    List<TagModel> models = DataAccessLayer.loadTags();
    for (TagModel tag in models) {
      tagViewModels.add(TagViewModel.fromModel(tag));
    }
    notifyListeners();
  }

  Future<void> persistTags() async {
    List<TagModel> models = [];
    for (TagViewModel tag in tagViewModels) {
      models.add(tag.tagModel);
    }
    DataAccessLayer.persistTags(models);
  }

  TagViewModel getTagById(String tagID) {
    TagViewModel model = TagViewModel();
    for (TagViewModel tag in _tagViewModels) {
      if (tag.id == tagID) {
        model = tag;
        break;
      }
    }
    return model;
  }

  void handleLogout() {
    _tagViewModels.clear();
  }

  List<TagViewModel> getFavoriteTags() {
    List<TagViewModel> tagViewModels = [];
    for (TagViewModel tagViewModel in _tagViewModels) {
      if (tagViewModel.favorite) {
        tagViewModels.add(tagViewModel);
      }
    }
    return tagViewModels;
  }

  Future<TagViewModel> createTag(BuildContext context, String encryptedTag) async{
    TagViewModel newTag = TagViewModel();
  String userName = context.read<CredentialsViewModel>().userName;
  String password = context.read<CredentialsViewModel>().password;
  String session = context.read<ConfigViewModel>().session;
  Map<String, String> header =
  HttpUtils.getHeaders(userName, password, session: session);
  String updateUrl = apiProtocol +
      context.read<ConfigViewModel>().serverURL +
      apiTagCreate;
  http.Response _tagCreationResponse = await HttpUtils.httpUpdate(
      updateUrl, header,
      body: getBodyForTagCreation(context,encryptedTag));
  if(_tagCreationResponse.statusCode == 200 ){
    var body = jsonDecode(_tagCreationResponse.body);
    newTag = await showTag(context, body['id']);
    if ( newTag.id = body['id']){
      _tagViewModels.add(newTag);
      notifyListeners();
    }
  }
  return newTag;
  }

 String getBodyForTagCreation(BuildContext context, String encryptedTag) {
    KeyChain keyChain = context.read<KeyChain>();

  return jsonEncode({
  'label': encryptedTag,
  'cseType': keyChain.type,
  'cseKey': keyChain.current,
  'color': "#B22222"
  });}

  Future<TagViewModel> showTag(BuildContext context, String tagId) async{
    TagViewModel newTag = TagViewModel();
    String userName = context.read<CredentialsViewModel>().userName;
    String password = context.read<CredentialsViewModel>().password;
    String session = context.read<ConfigViewModel>().session;
    Map<String, String> header =
    HttpUtils.getHeaders(userName, password, session: session);
    String updateUrl = apiProtocol +
        context.read<ConfigViewModel>().serverURL +
        apiTagShow;
    http.Response _tagCreationResponse = await HttpUtils.httpUpdate(
        updateUrl, header,
        body: jsonEncode({"id":tagId}));
    if(_tagCreationResponse.statusCode == 200 ){
      newTag = TagViewModel.fromMap(jsonDecode(_tagCreationResponse.body));
    }  return newTag;
  }

}
