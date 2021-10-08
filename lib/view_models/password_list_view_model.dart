import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/models/password_model.dart';
import 'package:nextcloud_password_client/utils/data_access_layer.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';

class PasswordListViewModel extends ChangeNotifier {
  Map<String, List<PasswordViewModel>> _passwordViewModels = {};

  PasswordListViewModel();

  Map<String, List<PasswordViewModel>> get passwordViewModels =>
      _passwordViewModels;

  set passwordViewModels(
      Map<String, List<PasswordViewModel>> passwordViewModels) {
    _passwordViewModels = passwordViewModels;
    notifyListeners();
  }

  List<PasswordViewModel> getPasswordByFolder(String folderID) {
    List<PasswordViewModel> models = [];
    if (folderID.isEmpty || folderID == apiRootFolder) {
      for (var element in passwordViewModels.values) {
        models.addAll(element);
      }
    } else {
      if (_passwordViewModels.containsKey(folderID)) {
        models.addAll(_passwordViewModels[folderID]!);
      }
    }

    return models;
  }

  Future<void> initialize() async {
    await loadPasswords();
  }

  Future<void> loadPasswords() async {
    List<PasswordModel> models = await DataAccessLayer.loadPasswords();
    for (PasswordModel password in models) {
      if (!_passwordViewModels.containsKey(password.folder)) {
        _passwordViewModels[password.folder] = [];
      }
      _passwordViewModels[password.folder]!
          .add(PasswordViewModel.fromModel(password));
    }
  }

  Future<void> persistPasswords() async {
    List<PasswordModel> models = [];
    _passwordViewModels.forEach((passwordId, passwordList) {
      for (PasswordViewModel password in passwordList) {
        models.add(password.passwordModel);
      }
    });
    for (var password in _passwordViewModels.values) {
      models.addAll(password.toList());
    }
    DataAccessLayer.persistPasswords(models);
  }

  PasswordViewModel getPasswordById(String passwordID) {
    PasswordViewModel model = PasswordViewModel();
    if (passwordID.isEmpty) {
      if (_passwordViewModels.isNotEmpty) {
        model = _passwordViewModels.values.first.first;
      }
    } else {
      _passwordViewModels.forEach((folderID, passwordList) {
        for (var password in passwordList) {
          if (password.id == passwordID) {
            model = password;
          }
        }
      });
    }
    return model;
  }
}
