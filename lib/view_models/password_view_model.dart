import 'package:nextcloud_password_client/models/password_model.dart';

class PasswordViewModel extends PasswordModel {
  late PasswordModel passwordModel = PasswordModel();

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
    password['share'] == null
        ? passwordModel.share = share = ''
        : passwordModel.share = share = password['share'];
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
    share = passwordModel.share;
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
    passwordModel.share = share;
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
  }
}
