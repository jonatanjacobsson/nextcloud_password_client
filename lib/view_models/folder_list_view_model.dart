import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/models/folder_model.dart';
import 'package:nextcloud_password_client/utils/data_access_layer.dart';
import 'package:nextcloud_password_client/view_models/folder_view_model.dart';

class FolderListViewModel extends ChangeNotifier {
  Map<String, List<FolderViewModel>> _folderViewModels = {};

  FolderListViewModel();

  Map<String, List<FolderViewModel>> get folderViewModels => _folderViewModels;

  set folderViewModels(Map<String, List<FolderViewModel>> folderViewModels) {
    _folderViewModels = folderViewModels;
    notifyListeners();
  }

  Future<void> initialize() async {
    await loadFolder();
  }

  Future<void> loadFolder() async {
    List<FolderModel> models = await DataAccessLayer.loadFolder();
    for (FolderModel folder in models) {
      if (!_folderViewModels.containsKey(folder.parent)) {
        _folderViewModels[folder.parent] = [];
      }
      _folderViewModels[folder.parent]!.add(FolderViewModel.fromModel(folder));
    }
  }

  Future<void> persistFolder() async {
    List<FolderModel> models = [];
    _folderViewModels.forEach((folderId, folderList) {
      for (FolderViewModel folder in folderList) {
        models.add(folder.folderModel);
      }
    });
    DataAccessLayer.persistFolder(models);
  }

  FolderViewModel getFolderById(String folderID) {
    FolderViewModel model = FolderViewModel();
    _folderViewModels.forEach((key, value) {
      for (var element in value) {
        if (element.id == folderID) {
          model = element;
        }
      }
    });
    return model;
  }
}
