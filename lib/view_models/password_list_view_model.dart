// Dart imports:
import 'dart:convert';

// Flutter imports:
import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/provider/nextcloud_password_provider.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/view_models/tag_view_model.dart';

// Package imports:
import 'package:trina_grid/trina_grid.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/constants/app_constants.dart';
import 'package:nextcloud_password_client/enums/nodes.dart';
import 'package:nextcloud_password_client/enums/security.dart';
import 'package:nextcloud_password_client/interfaces/view_model_interface.dart';
import 'package:nextcloud_password_client/models/password_model.dart';
import 'package:nextcloud_password_client/utils/data_access_layer.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_share_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/widgets/password_grid/password_row.dart';

import 'config_view_model.dart';

class PasswordListViewModel extends ChangeNotifier
    implements ViewModelInterface {
  DataAccessLayer dataAccessLayer;
  late TrinaGridStateManager trinaStateManager;
  Map<String, List<PasswordViewModel>> _passwordViewModels = {};
  List<PasswordViewModel> _filteredPasswordViewModels = [];
  List<PasswordViewModel> _filteredPasswordsBeforeSearch = [];
  List<TrinaRow> _passwordRows = [];
  List<TrinaRow> _passwordRowsBeforeSearch = [];
  bool _isSearching = false;
  int numberOfSecurePasswords = 0;
  int numberOfWeakPasswords = 0;
  int numberOfBreachedPasswords = 0;
  int numberOfSharedPasswordsByYou = 0;
  int numberOfSharedPasswordsWithYou = 0;
  Map<String, int> numberOfTaggedPasswords = {};
  Map<String, int> numberOfFolderPasswords = {};

  PasswordListViewModel({DataAccessLayer? dataAccessLayer})
    : dataAccessLayer = dataAccessLayer ?? DataAccessLayer();

  List<PasswordViewModel> get filteredPasswordViewModels =>
      _filteredPasswordViewModels;

  Map<String, List<PasswordViewModel>> get passwordViewModels =>
      _passwordViewModels;

  void updatePasswordViewModels(
    Map<String, List<PasswordViewModel>> newPasswordViewModels,
  ) {
    _passwordViewModels = Map.from(newPasswordViewModels);
    getPasswordsCount();
    notifyListeners();
  }

  void setFavoritePasswords(BuildContext context) {
    trinaStateManager.removeRows(_passwordRows);
    _passwordRows = [];
    _filteredPasswordViewModels = [];

    for (var passwordViewModels in passwordViewModels.values) {
      for (PasswordViewModel passwordViewModel in passwordViewModels) {
        if (passwordViewModel.favorite) {
          _filteredPasswordViewModels.add(passwordViewModel);
        }
      }
    }

    _passwordRows.addAll(getPasswordRows(context, _filteredPasswordViewModels));
    resetTrinaGrid(context);
  }

  void setPasswordsByFolder(BuildContext context, String folderID) {
    trinaStateManager.removeRows(_passwordRows);
    _filteredPasswordViewModels = [];
    _passwordRows = [];

    if (folderID.isEmpty || folderID == apiRootFolder) {
      for (var passwords in passwordViewModels.values) {
        _filteredPasswordViewModels.addAll(passwords);
        _passwordRows.addAll(getPasswordRows(context, passwords));
      }
    } else {
      final folderPasswords = _passwordViewModels[folderID];
      if (folderPasswords != null) {
        _filteredPasswordViewModels.addAll(folderPasswords);
        _passwordRows.addAll(getPasswordRows(context, folderPasswords));
      }
    }

    resetTrinaGrid(context);
  }

  void searchPasswords(BuildContext context, String searchString) {
    trinaStateManager.removeRows(_passwordRows);

    if (searchString.isEmpty) {
      _isSearching = false;
      _filteredPasswordViewModels = _filteredPasswordsBeforeSearch;
      _passwordRows = _passwordRowsBeforeSearch;
      _filteredPasswordsBeforeSearch = [];
      _passwordRowsBeforeSearch = [];
    } else {
      KeyChain keyChain = context.read<ConfigViewModel>().keyChain;

      if (!_isSearching) {
        // snapshot the pre-search view once, as copies - assigning the list
        // references here and clearing the working lists below would empty
        // the backup as well and leave nothing to restore
        _filteredPasswordsBeforeSearch = List.from(_filteredPasswordViewModels);
        _passwordRowsBeforeSearch = List.from(_passwordRows);
      }

      _isSearching = true;
      _passwordRows = [];
      _filteredPasswordViewModels = [];

      for (var passwordViewModels in passwordViewModels.values) {
        for (PasswordViewModel passwordViewModel in passwordViewModels) {
          String searchVariables =
              '${keyChain.decrypt(passwordViewModel.cseKey, passwordViewModel.label)}_${keyChain.decrypt(passwordViewModel.cseKey, passwordViewModel.username)}_${keyChain.decrypt(passwordViewModel.cseKey, passwordViewModel.url)}_${keyChain.decrypt(passwordViewModel.cseKey, passwordViewModel.customFields)}'
                  .toLowerCase();

          if (searchVariables.contains(searchString.toLowerCase()) &&
              !_filteredPasswordViewModels.contains(passwordViewModel)) {
            _filteredPasswordViewModels.add(passwordViewModel);
          }
        }
      }

      _passwordRows.addAll(
        getPasswordRows(context, _filteredPasswordViewModels),
      );
    }

    resetTrinaGrid(context);
  }

  @override
  Future<void> initialize() async {
    loadModel();
  }

  @override
  void loadModel() {
    List<PasswordModel> models = dataAccessLayer.loadPasswords();

    for (PasswordModel password in models) {
      if (!_passwordViewModels.containsKey(password.folder)) {
        _passwordViewModels[password.folder] = [];
      }

      _passwordViewModels[password.folder]!.add(
        PasswordViewModel.fromModel(password),
      );
    }

    notifyListeners();
  }

  @override
  Future<void> persistModel([
    bool saveCredentials = false,
    bool saveMasterPassword = false,
  ]) async {
    List<PasswordModel> models = [];

    for (List<PasswordViewModel> viewModels in _passwordViewModels.values) {
      for (PasswordViewModel password in viewModels) {
        models.add(password.passwordModel);
      }
    }

    dataAccessLayer.persistPasswords(models);
  }

  void removeTag(TagViewModel tagViewMdoel) {
    for (List<PasswordViewModel> passwords in _passwordViewModels.values) {
      for (PasswordViewModel password in passwords) {
        if (password.tags.contains(tagViewMdoel.id)) {
          password.tags.remove(tagViewMdoel.id);
        }
      }
    }
    notifyListeners();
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

  @override
  void handleLogout() {
    _passwordViewModels.clear();
  }

  void setPasswordsByTag(BuildContext context, String id) {
    trinaStateManager.removeRows(_passwordRows);
    _filteredPasswordViewModels = [];
    _passwordRows = [];

    for (var passwordViewModels in passwordViewModels.values) {
      for (PasswordViewModel passwordViewModel in passwordViewModels) {
        if (passwordViewModel.tags.contains(id)) {
          _filteredPasswordViewModels.add(passwordViewModel);
        }
      }
    }

    _passwordRows.addAll(getPasswordRows(context, _filteredPasswordViewModels));
    resetTrinaGrid(context);
  }

  void setPasswordsByShare(BuildContext context, bool sharedByYou) {
    trinaStateManager.removeRows(_passwordRows);
    _filteredPasswordViewModels = [];
    _passwordRows = [];

    for (var passwordViewModels in passwordViewModels.values) {
      for (PasswordViewModel passwordViewModel in passwordViewModels) {
        for (PasswordShareViewModel share
            in passwordViewModel.shareViewModels) {
          if (sharedByYou) {
            if (share.owner['id'] ==
                context.read<CredentialsViewModel>().userName) {
              if (!_filteredPasswordViewModels.contains(passwordViewModel)) {
                _filteredPasswordViewModels.add(passwordViewModel);
              }
            }
          } else {
            if (share.receiver['id'] ==
                context.read<CredentialsViewModel>().userName) {
              if (!_filteredPasswordViewModels.contains(passwordViewModel)) {
                _filteredPasswordViewModels.add(passwordViewModel);
              }
            }
          }
        }
      }
    }

    _passwordRows.addAll(getPasswordRows(context, _filteredPasswordViewModels));
    resetTrinaGrid(context);
  }

  void setSecurePasswords(BuildContext context, Security security) {
    trinaStateManager.removeRows(_passwordRows);
    _filteredPasswordViewModels = [];
    _passwordRows = [];

    for (var passwordViewModels in passwordViewModels.values) {
      for (PasswordViewModel passwordViewModel in passwordViewModels) {
        switch (security) {
          case Security.secure:
            if (passwordViewModel.status == securityStatusSecure) {
              _filteredPasswordViewModels.add(passwordViewModel);
            }

            break;

          case Security.weak:
            if (passwordViewModel.status == securityStatusWeak) {
              _filteredPasswordViewModels.add(passwordViewModel);
            }

            break;

          case Security.breached:
            if (passwordViewModel.status == securityStatusBreached) {
              _filteredPasswordViewModels.add(passwordViewModel);
            }

            break;
        }
      }
    }

    _passwordRows.addAll(getPasswordRows(context, _filteredPasswordViewModels));
    resetTrinaGrid(context);
  }

  void resetTrinaGrid(BuildContext context) {
    trinaStateManager.appendRows(_passwordRows);

    if (trinaStateManager.getSortedColumn != null) {
      switch (trinaStateManager.getSortedColumn!.sort) {
        case TrinaColumnSort.none:
          break;

        case TrinaColumnSort.ascending:
          trinaStateManager.sortAscending(trinaStateManager.getSortedColumn!);

          break;

        case TrinaColumnSort.descending:
          trinaStateManager.sortDescending(trinaStateManager.getSortedColumn!);

          break;
      }
    }

    trinaStateManager.notifyListeners();
  }

  void setRecentPasswords(BuildContext context) {
    trinaStateManager.removeRows(_passwordRows);
    _filteredPasswordViewModels = [];
    _passwordRows = [];

    List<PasswordViewModel> sortedPasswordViewModels = [];

    for (var passwordViewModels in passwordViewModels.values) {
      sortedPasswordViewModels.addAll(passwordViewModels);
    }

    sortedPasswordViewModels.sort();

    for (int i = 1; i <= maxRecentPasswords; i++) {
      _filteredPasswordViewModels.add(sortedPasswordViewModels[i]);
    }

    _passwordRows.addAll(getPasswordRows(context, _filteredPasswordViewModels));
    resetTrinaGrid(context);
  }

  void setPasswordsInitially(BuildContext context) {
    if (!_isSearching) {
      ViewState viewState = context.read<ViewState>();

      switch (viewState.selectedNode) {
        case Nodes.all:
          setPasswordsByFolder(context, apiRootFolder);

          break;

        case Nodes.folder:
          setPasswordsByFolder(context, viewState.selectedFolder);

          break;

        case Nodes.recent:
          setRecentPasswords(context);

          break;

        case Nodes.favorite:
          if (viewState.selectedFolder.isNotEmpty) {
            setPasswordsByFolder(context, viewState.selectedFolder);
          } else if (viewState.selectedTag.isNotEmpty) {
            setPasswordsByTag(context, viewState.selectedTag);
          } else {
            setFavoritePasswords(context);
          }

          break;

        case Nodes.shared:
          setPasswordsByShare(context, viewState.sharedByYou);

          break;

        case Nodes.tag:
          setPasswordsByTag(context, viewState.selectedTag);

          break;

        case Nodes.security:
          setSecurePasswords(context, viewState.selectedSecurity);

          break;
      }
    }
  }

  TrinaRow? getRowByPassword(String selectedPassword) {
    TrinaRow? trinaRow;

    for (TrinaRow row in _passwordRows) {
      if (row.key.toString() == selectedPassword) {
        trinaRow = row;
      }
    }

    return trinaRow;
  }

  @override
  void refreshDataModels() {
    for (var passwordViewModels in passwordViewModels.values) {
      for (PasswordViewModel passwordViewModel in passwordViewModels) {
        passwordViewModel.refreshDataModel();
      }
    }
  }

  @override
  void refreshViewModels() {
    for (var passwordViewModels in passwordViewModels.values) {
      for (PasswordViewModel passwordViewModel in passwordViewModels) {
        passwordViewModel.refreshViewModel(passwordViewModel.passwordModel);
      }
    }
  }

  void reassignPasswordToFolder(
    BuildContext context,
    PasswordViewModel password,
  ) {
    for (List<PasswordViewModel> passwords in _passwordViewModels.values) {
      passwords.removeWhere((element) => element.id == password.id);
    }

    _passwordViewModels[password.folder]?.add(password);
    setPasswordsInitially(context);
  }

  void delete(
    BuildContext context, {
    String? passwordId,
    PasswordViewModel? password,
  }) async {
    late PasswordViewModel passwordViewModel;

    if (passwordId != null) {
      passwordViewModel = getPasswordById(passwordId);
    } else if (password != null) {
      passwordViewModel = password;
    } else {
      return;
    }

    NextcloudPasswordProvider.deletePassword(
      jsonEncode({'id': passwordViewModel.id}),
    );

    for (List<PasswordViewModel> pws in passwordViewModels.values) {
      pws.remove(passwordViewModel);
    }

    _filteredPasswordViewModels.remove(passwordViewModel);
    trinaStateManager.removeRows(_passwordRows);
    _passwordRows.clear();
    _passwordRows.addAll(getPasswordRows(context, _filteredPasswordViewModels));

    resetTrinaGrid(context);
    notifyListeners();
  }

  void notify(){
    notifyListeners();
  }

  void getPasswordsCount() {
    numberOfSecurePasswords = 0;
    numberOfWeakPasswords = 0;
    numberOfBreachedPasswords = 0;
    numberOfSharedPasswordsByYou = 0;
    numberOfSharedPasswordsWithYou = 0;
    numberOfTaggedPasswords = {};
    numberOfFolderPasswords = {};
    int apiRootFolderCount = 0;

    for (var passwordViewModels in _passwordViewModels.values) {
      for (PasswordViewModel passwordViewModel in passwordViewModels) {
        apiRootFolderCount += 1;
        numberOfFolderPasswords.addAll({apiRootFolder: apiRootFolderCount});

        switch (passwordViewModel.status) {
          case securityStatusSecure:
            numberOfSecurePasswords += 1;

            break;

          case securityStatusWeak:
            numberOfWeakPasswords += 1;

            break;

          case securityStatusBreached:
            numberOfBreachedPasswords += 1;

            break;
        }

        if (passwordViewModel.shared) {
          numberOfSharedPasswordsByYou += 1;
        }

        if (passwordViewModel.shares.isNotEmpty) {
          numberOfSharedPasswordsWithYou += 1;
        }

        for (String tag in passwordViewModel.tags) {
          if (numberOfTaggedPasswords.containsKey(tag)) {
            int count = numberOfTaggedPasswords[tag]!;
            count += 1;
            numberOfTaggedPasswords.update(tag, (value) => count);
          } else {
            numberOfTaggedPasswords.addAll({tag: 1});
          }
        }

        if (numberOfFolderPasswords.containsKey(passwordViewModel.folder)) {
          int count = numberOfFolderPasswords[passwordViewModel.folder]!;
          count += 1;
          numberOfFolderPasswords.update(
            passwordViewModel.folder,
            (value) => count,
          );
        } else {
          numberOfFolderPasswords.addAll({passwordViewModel.folder: 1});
        }
      }
    }
  }

  void handleAppClose(bool useLocalCopy) {
    if (!useLocalCopy) {
      dataAccessLayer.deletePasswords();
    }
  }
}
