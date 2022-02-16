// Dart imports:
import 'dart:convert';

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/interfaces/password_objects_interface.dart';
import 'package:nextcloud_password_client/models/password_model.dart';
import 'package:nextcloud_password_client/models/password_share_model.dart';
import 'package:nextcloud_password_client/utils/data_access_layer.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_share_view_model.dart';
import 'package:nextcloud_password_client/view_models/tag_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/tag_view_model.dart';

class PasswordViewModel extends PasswordModel
    implements Comparable<PasswordViewModel>, PasswordObjectsInterface {
  late DataAccessLayer dataAccessLayer;
  List<PasswordViewModel> revisionViewModels = [];
  List<PasswordShareViewModel> shareViewModels = [];
  PasswordModel _passwordModel = PasswordModel();
  PasswordShareViewModel passwordShareView = PasswordShareViewModel();
  PasswordModel get passwordModel => _passwordModel;
  PasswordShareViewModel get passwordShare => passwordShareView;
  PasswordViewModel();

  PasswordViewModel.fromModel(PasswordModel model) {
    _passwordModel = model;
    refreshViewModel();
  }

  PasswordViewModel.fromMap(Map<String, dynamic> password) {
    _passwordModel.id = id = password['id'] ?? id;
    _passwordModel.label = label = password['label'] ?? label;
    _passwordModel.username = username = password['username'] ?? username;
    _passwordModel.password = this.password = password['password'] ?? password;
    _passwordModel.url = url = password['url'] ?? url;
    _passwordModel.notes = notes = password['notes'] ?? notes;
    _passwordModel.customFields =
        customFields = password['customFields'].toString();
    _passwordModel.status = status = password['status'] ?? status;
    _passwordModel.statusCode =
        statusCode = password['statusCode'] ?? statusCode;
    _passwordModel.hash = hash = password['hash'] ?? hash;
    _passwordModel.folder = folder = password['folder'] ?? folder;
    _passwordModel.revision = revision = password['revision'] ?? revision;
    if (password['share'] != null) {
      passwordShareView = PasswordShareViewModel.fromMap(password['share']);
      _passwordModel.share = passwordShareView.passwordShareModel;
    }

    _passwordModel.shared = shared = password['shared'] ?? shared;
    _passwordModel.cseType = cseType = password['cseType'] ?? cseType;
    _passwordModel.cseKey = cseKey = password['cseKey'] ?? cseKey;
    _passwordModel.sseType = sseType = password['sseType'] ?? sseType;
    _passwordModel.client = client = password['client'] ?? client;
    _passwordModel.hidden = hidden = password['hidden'] ?? hidden;
    _passwordModel.trashed = trashed = password['trashed'] ?? trashed;
    _passwordModel.favorite = favorite = password['favorite'] ?? favorite;
    _passwordModel.editable = editable = password['editable'] ?? editable;
    _passwordModel.edited = edited = password['edited'] ?? edited;
    _passwordModel.created = created = password['created'] ?? created;
    _passwordModel.updated = updated = password['updated'] ?? updated;
    revisionViewModels = getRevisionsFromAPI(password['revisions'] ?? []);
    _passwordModel.revisions = getRevisionModelFromViewModels();
    _passwordModel.tags = tags = getTagIdsFromAPI(password['tags']);
    shareViewModels = getSharesFromAPI(password['shares'] ?? []);
    _passwordModel.shares = getShareModelsFromViewModels();
  }

  void refreshViewModel() {
    id = _passwordModel.id;
    label = _passwordModel.label;
    username = _passwordModel.username;
    password = _passwordModel.password;
    url = _passwordModel.url;
    notes = _passwordModel.notes;
    customFields = _passwordModel.customFields;
    status = _passwordModel.status;
    statusCode = _passwordModel.statusCode;
    hash = _passwordModel.hash;
    folder = _passwordModel.folder;
    revision = _passwordModel.revision;
    share = _passwordModel.share;
    shared = _passwordModel.shared;
    cseType = _passwordModel.cseType;
    cseKey = _passwordModel.cseKey;
    sseType = _passwordModel.sseType;
    client = _passwordModel.client;
    hidden = _passwordModel.hidden;
    trashed = _passwordModel.trashed;
    favorite = _passwordModel.favorite;
    editable = _passwordModel.editable;
    edited = _passwordModel.edited;
    created = _passwordModel.created;
    updated = _passwordModel.updated;
    revisionViewModels = getRevisionViewModelsFromModels(_passwordModel);
    tags = _passwordModel.tags;
    shareViewModels = getShareViewModelFromModels(_passwordModel);
    passwordShareView = PasswordShareViewModel.fromModel(_passwordModel.share);
  }

  refreshDataModel() {
    _passwordModel.id = id;
    _passwordModel.label = label;
    _passwordModel.username = username;
    _passwordModel.password = password;
    _passwordModel.url = url;
    _passwordModel.notes = notes;
    _passwordModel.customFields = customFields;
    _passwordModel.status = status;
    _passwordModel.statusCode = statusCode;
    _passwordModel.hash = hash;
    _passwordModel.folder = folder;
    _passwordModel.revision = revision;
    _passwordModel.share = passwordShareView.passwordShareModel;
    _passwordModel.shared = shared;
    _passwordModel.cseType = cseType;
    _passwordModel.cseKey = cseKey;
    _passwordModel.sseType = sseType;
    _passwordModel.client = client;
    _passwordModel.hidden = hidden;
    _passwordModel.trashed = trashed;
    _passwordModel.favorite = favorite;
    _passwordModel.editable = editable;
    _passwordModel.edited = edited;
    _passwordModel.created = created;
    _passwordModel.updated = updated;
    _passwordModel.revisions = getRevisionModelFromViewModels();
    _passwordModel.tags = tags;
    _passwordModel.shares = getShareModelsFromViewModels();
  }

  @override
  Future<void> setFavorite(BuildContext context, bool newFavorite) async {
    favorite = newFavorite;
    _passwordModel.favorite = favorite;
    dataAccessLayer.savePassword(_passwordModel);
    notifyListeners();
    http.Response _passwordUpdateResponse = await HttpUtils.httpUpdate(
        apiPasswordUpdate,
        body: getBodyForFavoriteUpdate());
    if (_passwordUpdateResponse.statusCode == 200) {
      var body = json.decode(_passwordUpdateResponse.body);
      PasswordViewModel revision = PasswordViewModel.fromModel(this);
      revision.id = body['revision'];
      revision.favorite = !revision.favorite;
      revisionViewModels.add(revision);
      revisions.add(revision._passwordModel);
    } else {
      showToast(AppLocalizations.of(context)!.passwordRemoteUpdateError,
          duration: const Duration(seconds: 5), context: context);
    }

    notifyListeners();
  }

  List<PasswordViewModel> getRevisionsFromAPI(
      List<Map<String, dynamic>> revisions) {
    List<PasswordViewModel> models = [];
    for (Map<String, dynamic> revision in revisions) {
      models.add(PasswordViewModel.fromMap(revision));
    }
    return models;
  }

  List<PasswordModel> getRevisionModelFromViewModels() {
    List<PasswordModel> models = [];
    for (PasswordViewModel revision in revisionViewModels) {
      models.add(revision._passwordModel);
    }
    return models;
  }

  List<PasswordViewModel> getRevisionViewModelsFromModels(
      PasswordModel passwordModel) {
    List<PasswordViewModel> models = [];
    for (PasswordModel revision in passwordModel.revisions) {
      models.add(PasswordViewModel.fromModel(revision));
    }
    return models;
  }

  List<String> getTagIdsFromAPI(tags) {
    List<String> tagLIST = [];
    for (String tag in tags) {
      tagLIST.add(tag);
    }
    return tagLIST;
  }

  List<PasswordShareViewModel> getSharesFromAPI(shares) {
    List<PasswordShareViewModel> models = [];
    for (Map<String, dynamic> share in shares) {
      models.add(PasswordShareViewModel.fromMap(share));
    }
    return models;
  }

  List<PasswordShareModel> getShareModelsFromViewModels() {
    List<PasswordShareModel> models = [];
    for (PasswordShareViewModel share in shareViewModels) {
      models.add(share.passwordShareModel);
    }
    return models;
  }

  List<PasswordShareViewModel> getShareViewModelFromModels(
      PasswordModel passwordModel) {
    List<PasswordShareViewModel> models = [];
    for (PasswordShareModel share in passwordModel.shares) {
      models.add(PasswordShareViewModel.fromModel(share));
    }
    return models;
  }

  @override
  int compareTo(PasswordViewModel other) {
    if (edited < other.edited) {
      return 1;
    } else if (edited > other.edited) {
      return -1;
    } else {
      return 0;
    }
  }

  String getBodyForFavoriteUpdate() {
    return jsonEncode({
      'id': id,
      'password': password,
      'label': label,
      'hash': hash,
      'cseType': cseType,
      'cseKey': cseKey,
      'favorite': favorite
    });
  }

  Future<void> deleteTag(
      BuildContext context, TagViewModel tagViewModel) async {
    tags.remove(tagViewModel.id);
    _passwordModel.tags = tags;
    dataAccessLayer.savePassword(_passwordModel);
    notifyListeners();
    context.read<PasswordListViewModel>().notifyListeners();
    http.Response _passwordUpdateResponse = await HttpUtils.httpUpdate(
        apiPasswordUpdate,
        body: getBodyForTagUpdate());
    if (_passwordUpdateResponse.statusCode == 200) {
      var body = json.decode(_passwordUpdateResponse.body);
      PasswordViewModel revision = PasswordViewModel.fromModel(this);
      revision.id = body['revision'];
      revisionViewModels.add(revision);
      revisions.add(revision._passwordModel);
    } else {
      showToast(AppLocalizations.of(context)!.passwordRemoteUpdateError,
          duration: const Duration(seconds: 5), context: context);
    }

    notifyListeners();
  }

  String getBodyForTagUpdate() {
    return jsonEncode({
      'id': id,
      'password': password,
      'label': label,
      'hash': hash,
      'cseType': cseType,
      'cseKey': cseKey,
      'tags': tags.isEmpty ? [''] : tags
    });
  }

  Future<void> addTag(BuildContext context, String newTag) async {
    context.read<ViewState>().inEditMode = true;
    KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
    PasswordListViewModel passwordList = context.read<PasswordListViewModel>();
    TagListViewModel tagListViewModel = context.read<TagListViewModel>();
    String encryptedTag =
        keyChain.encrypt(newTag, keyChain.type, keyChain.current);
    TagViewModel tag = tagListViewModel.getTagByLabel(encryptedTag);
    if (tag.label == encryptedTag) {
      tags.add(tag.id);
      passwordList.notifyListeners();
      notifyListeners();
      updatePassword(context);
    } else {
      TagViewModel tagTemp = TagViewModel();
      tagTemp.label = encryptedTag;
      tagTemp.id = context.read<ConfigViewModel>().geTemporaryID().toString();
      tagTemp.refreshDataModel();
      tagListViewModel.addTag(tagTemp);
      tags.add(tagTemp.id);
      passwordList.notifyListeners();
      notifyListeners();
      dataAccessLayer.savePassword(_passwordModel);
      tagListViewModel.createTag(context, tagTemp).then((newTag) {
        tags.remove(tagTemp.id);
        tags.add(newTag.id);
        tagListViewModel.deleteTag(tagTemp);
        updatePassword(context);
      });
    }
  }

  Future<void> updatePassword(BuildContext context) async {
    http.Response response = await HttpUtils.httpUpdate(apiPasswordUpdate,
        body: getBodyForTagUpdate());
    if (response.statusCode == 200) {
      var body = json.decode(response.body);
      PasswordViewModel revision = PasswordViewModel.fromModel(this);
      revision.id = body['revision'];
      revisionViewModels.add(revision);
      revisions.add(revision._passwordModel);
      notifyListeners();
    } else {
      showToast(AppLocalizations.of(context)!.passwordRemoteUpdateError,
          duration: const Duration(seconds: 5), context: context);
    }
    context.read<ViewState>().inEditMode = false;
    dataAccessLayer.savePassword(_passwordModel);
  }
}
