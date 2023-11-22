// Dart imports:
import 'dart:convert';

// Flutter imports:
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// Project imports:
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/interfaces/view_model_interface.dart';
import 'package:nextcloud_password_client/models/folder_model.dart';
import 'package:nextcloud_password_client/utils/data_access_layer.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';
import 'package:nextcloud_password_client/view_models/folder_view_model.dart';

class FolderListViewModel extends ChangeNotifier implements ViewModelInterface {
  Map<String, List<FolderViewModel>> _folderViewModels = {};
  DataAccessLayer dataAccessLayer;

  FolderListViewModel({DataAccessLayer? dataAccessLayer})
      : dataAccessLayer = dataAccessLayer ?? DataAccessLayer();

  Map<String, List<FolderViewModel>> get folderViewModels => _folderViewModels;

  set folderViewModels(Map<String, List<FolderViewModel>> folderViewModels) {
    _folderViewModels = folderViewModels;
    notifyListeners();
  }

  Map<String, List<FolderViewModel>> getFolderViewModels() => _folderViewModels;

  @override
  Future<void> initialize() async {
    loadModel();
  }

  @override
  void loadModel() {
    List<FolderModel> models = dataAccessLayer.loadFolder();
    for (FolderModel folder in models) {
      if (!_folderViewModels.containsKey(folder.parent)) {
        _folderViewModels[folder.parent] = [];
      }
      _folderViewModels[folder.parent]!.add(FolderViewModel.fromModel(folder));
    }
    notifyListeners();
  }

  @override
  Future<void> persistModel(
      [bool firstBool = false, bool secondBool = false]) async {
    List<FolderModel> models = [];
    for (List<FolderModel> folder in _folderViewModels.values) {
      models.addAll(folder);
    }
    dataAccessLayer.persistFolder(models);
  }

  FolderViewModel getFolderById(String folderID) {
    FolderViewModel model = FolderViewModel();
    if (_folderViewModels.containsKey(folderID)) {}
    _folderViewModels.forEach((key, value) {
      for (var folderViewModel in value) {
        if (folderViewModel.id == folderID) {
          model = folderViewModel;
        }
      }
    });
    return model;
  }

  @override
  void handleLogout() {
    _folderViewModels.clear();
    notifyListeners();
  }

  List<FolderViewModel> getFavoriteFolder() {
    List<FolderViewModel> models = [];
    for (List<FolderViewModel> folderViewModels in _folderViewModels.values) {
      for (FolderViewModel folderViewModel in folderViewModels) {
        if (folderViewModel.favorite) {
          models.add(folderViewModel);
        }
      }
    }
    return models;
  }

  FolderViewModel getDirectParent(BuildContext context, String folderID) {
    FolderViewModel parentFolder = FolderViewModel();
    parentFolder.id = apiRootFolder;
    parentFolder.label = AppLocalizations.of(context)!.all;
    for (List<FolderViewModel> folders in _folderViewModels.values) {
      for (FolderViewModel folder in folders) {
        if (folder.id == folderID) {
          parentFolder = folder;
          break;
        }
      }
    }
    return parentFolder;
  }

  List<String> getParentFolders(String selectedFolder) {
    List<String> parents = [];
    for (List<FolderViewModel> folders in _folderViewModels.values) {
      for (FolderViewModel folder in folders) {
        if (folder.id == selectedFolder) {
          parents.addAll(getParentFolders(folder.parent));
          parents.add(selectedFolder);
        }
      }
    }
    return parents;
  }

  @override
  void refreshDataModel() {
    for (List<FolderViewModel> folderViewModels in _folderViewModels.values) {
      for (FolderViewModel folderViewModel in folderViewModels) {
        folderViewModel.refreshModel(
            fromModel: folderViewModel, toModel: folderViewModel.folderModel);
      }
    }
  }

  @override
  void refreshViewModel() {
    for (List<FolderViewModel> folderViewModels in _folderViewModels.values) {
      for (FolderViewModel folderViewModel in folderViewModels) {
        folderViewModel.refreshModel(
            fromModel: folderViewModel.folderModel, toModel: folderViewModel);
      }
    }
  }

  void delete(BuildContext context,
      {String? folderId, FolderViewModel? folder}) async {
    late FolderViewModel folderViewModel;

    if (folderId != null) {
      folderViewModel = getFolderById(folderId);
    } else if (folder != null) {
      folderViewModel = folder;
    } else {
      return;
    }
    if (folderViewModel.id == apiRootFolder) {
      return;
    }
    HttpUtils().httpDelete(apiPostFolderDelete,
        body: jsonEncode({'id': folderViewModel.id}));

    removeFolder(folderViewModel);
    notifyListeners();
  }

  void removeFolder(FolderViewModel folderViewModel) {
    if (_folderViewModels.containsValue(folderViewModel)) {
      _folderViewModels.remove(folderViewModel.id);
    } else {
      for (List<FolderViewModel> folders in _folderViewModels.values) {
        if (folders.contains(folderViewModel)) {
          folders.remove(folderViewModel);
        }
      }
    }
  }

  void createFolder(BuildContext context, FolderViewModel newFolder) async {
    newFolder.id = UniqueKey().hashCode.toString();
    if (_folderViewModels.containsKey(newFolder.parent)) {
      _folderViewModels[newFolder.parent]!.add(newFolder);
    } else {
      _folderViewModels[newFolder.parent] = [newFolder];
    }
    notifyListeners();
    http.Response response = await HttpUtils().httpPost(apiPostFolderCreate,
        body: jsonEncode({
          'label': newFolder.label,
          'parent': newFolder.parent,
          'cseType': newFolder.cseType,
          'cseKey': newFolder.cseKey
        }));
    if (response.statusCode == 201) {
      var body = jsonDecode(response.body);
      _folderViewModels[newFolder.parent]!.remove(newFolder);
      newFolder.id = body['id'];
      _folderViewModels[newFolder.parent]!.add(newFolder);
      notifyListeners();
    } else {
      showToast(AppLocalizations.of(context)!.passwordRemoteUpdateError,
          duration: const Duration(seconds: 5), context: context);
    }
  }

  void updateFolder(BuildContext context, FolderViewModel folder) async {
    notifyListeners();
    http.Response response = await HttpUtils().httpUpdate(apiPatchFolderUpdate,
        body: jsonEncode({
          'id': folder.id,
          'label': folder.label,
          'parent': folder.parent,
          'cseType': folder.cseType,
          'cseKey': folder.cseKey,
          'favorite': folder.favorite,
          'hidden': folder.hidden
        }));
    if (response.statusCode != 200) {
      showToast(AppLocalizations.of(context)!.passwordRemoteUpdateError,
          duration: const Duration(seconds: 5), context: context);
    }
  }
}
