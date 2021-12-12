import 'package:nextcloud_password_client/models/password_model.dart';
import 'package:nextcloud_password_client/models/password_revision_model.dart';
import 'package:nextcloud_password_client/models/password_share_model.dart';
import 'package:nextcloud_password_client/view_models/password_revision_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_share_view_model.dart';

class PasswordViewModel extends PasswordModel
    implements Comparable<PasswordViewModel> {
  List<PasswordRevisionViewModel> revisionViewModels = [];
  List<PasswordShareViewModel> shareViewModels = [];
  PasswordModel passwordModel = PasswordModel();
  PasswordShareViewModel passwordShare = PasswordShareViewModel();
  List<dynamic> customFieldMap = [];

  PasswordViewModel();

  PasswordViewModel.fromModel(PasswordModel model) {
    passwordModel = model;
    refreshViewModel();
  }
  PasswordViewModel.fromMap(Map<String, dynamic> password) {
    passwordModel.id = id = password['id'];
    passwordModel.label = label = password['label'];
    passwordModel.username = username = password['username'];
    passwordModel.password = this.password = password['password'];
    passwordModel.url = url = password['url'];
    passwordModel.notes = notes = password['notes'];
    passwordModel.customFields = customFields = password['customFields'];
    passwordModel.status = status = password['status'];
    passwordModel.statusCode = statusCode = password['statusCode'];
    passwordModel.hash = hash = password['hash'];
    passwordModel.folder = folder = password['folder'];
    passwordModel.revision = revision = password['revision'];
    if (password['share'] != null) {
      passwordShare = PasswordShareViewModel.fromMap(password['share']);
      passwordModel.share = passwordShare.passwordShareModel;
    }

    passwordModel.shared = shared = password['shared'];
    passwordModel.cseType = cseType = password['cseType'];
    passwordModel.cseKey = cseKey = password['cseKey'];
    passwordModel.sseType = sseType = password['sseType'];
    passwordModel.client = client = password['client'];
    passwordModel.hidden = hidden = password['hidden'];
    passwordModel.trashed = trashed = password['trashed'];
    passwordModel.favorite = favorite = password['favorite'];
    passwordModel.editable = editable = password['editable'];
    passwordModel.edited = edited = password['edited'];
    passwordModel.created = created = password['created'];
    passwordModel.updated = updated = password['updated'];
    revisionViewModels = getRevisionsFromAPI(password['revisions']);
    passwordModel.revisions = getRevisionModelFromViewModels();
    passwordModel.tags = tags = getTagIdsFromAPI(password['tags']);
    shareViewModels = getSharesFromAPI(password['shares']);
    passwordModel.shares = getShareModelFromViewModels();
  }

  void refreshViewModel() {
    id = passwordModel.id;
    label = passwordModel.label;
    username = passwordModel.username;
    password = passwordModel.password;
    url = passwordModel.url;
    notes = passwordModel.notes;
    customFields = passwordModel.customFields;
    status = passwordModel.status;
    statusCode = passwordModel.statusCode;
    hash = passwordModel.hash;
    folder = passwordModel.folder;
    revision = passwordModel.revision;
    share = PasswordShareViewModel.fromModel(passwordModel.share);
    shared = passwordModel.shared;
    cseType = passwordModel.cseType;
    cseKey = passwordModel.cseKey;
    sseType = passwordModel.sseType;
    client = passwordModel.client;
    hidden = passwordModel.hidden;
    trashed = passwordModel.trashed;
    favorite = passwordModel.favorite;
    editable = passwordModel.editable;
    edited = passwordModel.edited;
    created = passwordModel.created;
    updated = passwordModel.updated;
    revisionViewModels = getRevisionViewModelFromModel(passwordModel);
    tags = passwordModel.tags;
    shareViewModels = getShareViewModelFromModel(passwordModel);
  }

  refreshModel() {
    passwordModel.id = id;
    passwordModel.label = label;
    passwordModel.username = username;
    passwordModel.password = password;
    passwordModel.url = url;
    passwordModel.notes = notes;
    passwordModel.customFields = customFields;
    passwordModel.status = status;
    passwordModel.statusCode = statusCode;
    passwordModel.hash = hash;
    passwordModel.folder = folder;
    passwordModel.revision = revision;
    passwordModel.share = passwordShare.passwordShareModel;
    passwordModel.shared = shared;
    passwordModel.cseType = cseType;
    passwordModel.cseKey = cseKey;
    passwordModel.sseType = sseType;
    passwordModel.client = client;
    passwordModel.hidden = hidden;
    passwordModel.trashed = trashed;
    passwordModel.favorite = favorite;
    passwordModel.editable = editable;
    passwordModel.edited = edited;
    passwordModel.created = created;
    passwordModel.updated = updated;
    passwordModel.revisions = getRevisionModelFromViewModels();
    passwordModel.tags = tags;
    passwordModel.shares = getShareModelFromViewModels();
  }

  List<PasswordRevisionViewModel> getRevisionsFromAPI(revisions) {
    List<PasswordRevisionViewModel> models = [];
    for (Map<String, dynamic> revision in revisions) {
      models.add(PasswordRevisionViewModel.fromMap(revision));
    }
    return models;
  }

  List<PasswordRevisionModel> getRevisionModelFromViewModels() {
    List<PasswordRevisionModel> models = [];
    for (PasswordRevisionViewModel revision in revisionViewModels) {
      models.add(revision.passwordRevisionModel);
    }
    return models;
  }

  List<PasswordRevisionViewModel> getRevisionViewModelFromModel(
      PasswordModel passwordModel) {
    List<PasswordRevisionViewModel> models = [];
    for (PasswordRevisionModel revision in passwordModel.revisions) {
      models.add(PasswordRevisionViewModel.fromModel(revision));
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

  List<PasswordShareModel> getShareModelFromViewModels() {
    List<PasswordShareModel> models = [];
    for (PasswordShareViewModel share in shareViewModels) {
      models.add(share.passwordShareModel);
    }
    return models;
  }

  List<PasswordShareViewModel> getShareViewModelFromModel(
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
}
