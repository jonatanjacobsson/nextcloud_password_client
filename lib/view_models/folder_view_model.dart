// Project imports:
import 'package:nextcloud_password_client/models/folder_model.dart';

class FolderViewModel extends FolderModel {
  FolderModel _folderModel = FolderModel();
  FolderModel get folderModel => _folderModel;
  FolderViewModel();

  FolderViewModel.fromModel(FolderModel model) {
    _folderModel = model;
    refreshViewModel();
  }

  FolderViewModel.fromMap(Map<String, dynamic> folder) {
    _folderModel = FolderModel();
    _folderModel.id = id = folder['id'] ?? id;
    _folderModel.label = label = folder['label'] ?? label;
    _folderModel.parent = parent = folder['parent'] ?? parent;
    _folderModel.revision = revision = folder['revision'] ?? revision;
    _folderModel.cseType = cseType = folder['cseType'] ?? cseType;
    _folderModel.cseKey = cseKey = folder['cseKey'] ?? cseKey;
    _folderModel.sseType = sseType = folder['sseType'] ?? sseType;
    _folderModel.client = client = folder['client'] ?? client;
    _folderModel.hidden = hidden = folder['hidden'] ?? hidden;
    _folderModel.trashed = trashed = folder['trashed'] ?? trashed;
    _folderModel.favorite = favorite = folder['favorite'] ?? favorite;
    _folderModel.created = created = folder['created'] ?? created;
    _folderModel.updated = updated = folder['updated'] ?? updated;
    _folderModel.edited = edited = folder['edited'] ?? edited;
  }

  void refreshViewModel() {
    id = _folderModel.id;
    label = _folderModel.label;
    parent = _folderModel.parent;
    revision = _folderModel.revision;
    cseType = _folderModel.cseType;
    cseKey = _folderModel.cseKey;
    sseType = _folderModel.sseType;
    client = _folderModel.client;
    hidden = _folderModel.hidden;
    trashed = _folderModel.trashed;
    favorite = _folderModel.favorite;
    created = _folderModel.created;
    updated = _folderModel.updated;
    edited = _folderModel.edited;
  }

  void refreshDataModel() {
    _folderModel.id = id;
    _folderModel.label = label;
    _folderModel.parent = parent;
    _folderModel.revision = revision;
    _folderModel.cseType = cseType;
    _folderModel.cseKey = cseKey;
    _folderModel.sseType = sseType;
    _folderModel.client = client;
    _folderModel.hidden = hidden;
    _folderModel.trashed = trashed;
    _folderModel.favorite = favorite;
    _folderModel.created = created;
    _folderModel.updated = updated;
    _folderModel.edited = edited;
  }
}
