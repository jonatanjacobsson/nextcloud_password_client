// Dart imports:
import 'dart:math';

// Flutter imports:
import 'package:flutter/foundation.dart';

// Package imports:
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

// Project imports:
import 'package:nextcloud_password_client/models/folder_model.dart';
import 'package:nextcloud_password_client/utils/data_access_layer.dart';
import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_view_model.dart';
import 'shared_mocks.mocks.dart';

@GenerateMocks([DataAccessLayer])
void main() {
  MockDataAccessLayer dataAccessLayer = MockDataAccessLayer();
  FolderListViewModel folderListViewModel = FolderListViewModel();
  folderListViewModel.dataAccessLayer = dataAccessLayer;
  Map<String, List<FolderViewModel>> folderViewModels = {};
  for (FolderModel folder in dataAccessLayer.loadFolder()) {
    if (!folderViewModels.containsKey(folder.parent)) {
      folderViewModels[folder.parent] = [];
    }
    folderViewModels[folder.parent]!.add(FolderViewModel.fromModel(folder));
  }
  test('loadModel', () {
    List<FolderModel> folders = dataAccessLayer.loadFolder();
    expect(folders, dataAccessLayer.loadFolder());
  });

  test('initialize', () {
    clearInteractions(dataAccessLayer);
    when(folderListViewModel.initialize()).thenAnswer((_) async {
      expect(folderViewModels == folderListViewModel.folderViewModels, true);
      verify(() => dataAccessLayer.loadFolder()).called(1);
    });
  });
  test('setFolderViewModels', () {
    folderListViewModel.folderViewModels = {};
    folderListViewModel.folderViewModels = folderViewModels;
    expect(folderViewModels, folderListViewModel.folderViewModels);
  });

  test('persistModel', () {
    when(folderListViewModel.persistModel()).thenAnswer((_) async {
      verify(() => dataAccessLayer
              .persistFolder([folderViewModels.values.first.first.folderModel]))
          .called(1);
    });
  });

  test('getFolderById', () {
    folderListViewModel.folderViewModels = folderViewModels;
    FolderViewModel localFolder = folderViewModels.values.first.first;
    FolderViewModel folder = folderListViewModel.getFolderById(localFolder.id);
    expect(folder, localFolder);
  });

  test('getFavoriteFolder', () {
    folderListViewModel.folderViewModels = folderViewModels;
    List<FolderViewModel> favorites = [];
    for (List<FolderViewModel> folderViewModels in folderViewModels.values) {
      for (FolderViewModel folderViewModel in folderViewModels) {
        if (folderViewModel.id == '77f4d132-7be3-4592-9b6b-0268380fd803' ||
            folderViewModel.id == '973faede-9bbf-4fb2-a625-a34acbbe6e8b' ||
            folderViewModel.id == 'fb8ab5f8-52ba-4c44-90a0-276a672e012d') {
          favorites.add(folderViewModel);
        }
      }
    }
    favorites.sort(((a, b) => a.id.compareTo(b.id)));
    List<FolderViewModel> viewModelsFromListView =
        folderListViewModel.getFavoriteFolder();
    viewModelsFromListView.sort(((a, b) => a.id.compareTo(b.id)));
    expect(listEquals(favorites, viewModelsFromListView), true);
  });

  test('getParentFolder', () {
    folderListViewModel.folderViewModels = folderViewModels;
    List<String> parents = [];
    List<String> parentsFromListViewModel = [];
    for (List<FolderViewModel> folderViewModels in folderViewModels.values) {
      for (FolderViewModel folderViewModel in folderViewModels) {
        if (folderViewModel.id == 'b2ab16e6-994c-47ac-8324-7b6c0f6f4553' ||
            folderViewModel.id == '7575ef5e-68ef-4bdb-bdb5-442accf73499' ||
            folderViewModel.id == '00000000-0000-0000-0000-000000000000') {
          parents.add(folderViewModel.id);
        }
      }
    }
    parents.sort((a, b) => a.compareTo(b));
    parentsFromListViewModel = folderListViewModel
        .getParentFolder('b2ab16e6-994c-47ac-8324-7b6c0f6f4553');
    parentsFromListViewModel.sort((a, b) => a.compareTo(b));
    expect(listEquals(parents, parentsFromListViewModel), true);
  });

  test('logout', () {
    folderListViewModel.folderViewModels = folderViewModels;
    folderListViewModel.handleLogout();
    expect(folderListViewModel.folderViewModels.isEmpty, true);
  });
}
