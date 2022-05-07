// Project imports:
import 'package:nextcloud_password_client/models/folder_model.dart';

class FolderViewModel extends FolderModel {
  FolderModel _folderModel = FolderModel();
  FolderModel get folderModel => _folderModel;
  FolderViewModel();
  @override
  List<dynamic> get props => super.props;

  FolderViewModel.fromModel(FolderModel model) {
    _folderModel = FolderModel();
    refreshModel(fromModel: model, toModel: this);
    refreshModel(fromModel: this, toModel: _folderModel);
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

  void refreshModel(
      {required FolderModel fromModel, required FolderModel toModel}) {
    toModel.id = fromModel.id;
    toModel.label = fromModel.label;
    toModel.parent = fromModel.parent;
    toModel.revision = fromModel.revision;
    toModel.cseType = fromModel.cseType;
    toModel.cseKey = fromModel.cseKey;
    toModel.sseType = fromModel.sseType;
    toModel.client = fromModel.client;
    toModel.hidden = fromModel.hidden;
    toModel.trashed = fromModel.trashed;
    toModel.favorite = fromModel.favorite;
    toModel.created = fromModel.created;
    toModel.updated = fromModel.updated;
    toModel.edited = fromModel.edited;
  }
}
