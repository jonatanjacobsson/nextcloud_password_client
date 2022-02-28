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
import '../shared.mocks.dart';

@GenerateMocks([DataAccessLayer])
void main() {
  MockDataAccessLayer dataAccessLayer = MockDataAccessLayer();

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
    FolderListViewModel folderListViewModel = FolderListViewModel();
    clearInteractions(dataAccessLayer);
    folderListViewModel.dataAccessLayer = dataAccessLayer;
    when(folderListViewModel.initialize()).thenAnswer((_) async {
      expect(folderViewModels == folderListViewModel.folderViewModels, true);
      verify(() => dataAccessLayer.loadFolder()).called(1);
    });
  });
  test('setFolderViewModels', () {
    FolderListViewModel folderListViewModel = FolderListViewModel();
    folderListViewModel.dataAccessLayer = dataAccessLayer;
    folderListViewModel.folderViewModels =
        folderListViewModel.folderViewModels =
            Map<String, List<FolderViewModel>>.from(folderViewModels);

    expect(folderViewModels, folderListViewModel.folderViewModels);
  });

  test('persistModel', () {
    FolderListViewModel folderListViewModel = FolderListViewModel();
    folderListViewModel.dataAccessLayer = dataAccessLayer;
    folderListViewModel.folderViewModels =
        folderListViewModel.folderViewModels =
            Map<String, List<FolderViewModel>>.from(folderViewModels);

    when(folderListViewModel.persistModel()).thenAnswer((_) async {
      verify(() => dataAccessLayer
              .persistFolder([folderViewModels.values.first.first.folderModel]))
          .called(1);
    });
  });

  test('getFolderById', () {
    FolderListViewModel folderListViewModel = FolderListViewModel();
    folderListViewModel.dataAccessLayer = dataAccessLayer;
    folderListViewModel.folderViewModels =
        folderListViewModel.folderViewModels =
            Map<String, List<FolderViewModel>>.from(folderViewModels);

    FolderViewModel localFolder = folderViewModels.values.first.first;
    FolderViewModel folder = folderListViewModel.getFolderById(localFolder.id);
    expect(folder, localFolder);
  });

  test('getFavoriteFolder', () {
    FolderListViewModel folderListViewModel = FolderListViewModel();
    folderListViewModel.dataAccessLayer = dataAccessLayer;
    folderListViewModel.folderViewModels =
        folderListViewModel.folderViewModels =
            Map<String, List<FolderViewModel>>.from(folderViewModels);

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
    FolderListViewModel folderListViewModel = FolderListViewModel();
    folderListViewModel.dataAccessLayer = dataAccessLayer;
    folderListViewModel.folderViewModels =
        folderListViewModel.folderViewModels =
            Map<String, List<FolderViewModel>>.from(folderViewModels);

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
    FolderListViewModel folderListViewModel = FolderListViewModel();
    folderListViewModel.dataAccessLayer = dataAccessLayer;
    folderListViewModel.folderViewModels =
        folderListViewModel.folderViewModels =
            Map<String, List<FolderViewModel>>.from(folderViewModels);

    folderListViewModel.handleLogout();
    expect(folderListViewModel.folderViewModels.isEmpty, true);
  });
  test('refreshDataModel', () {
    FolderListViewModel folderListViewModel = FolderListViewModel();
    folderListViewModel.dataAccessLayer = dataAccessLayer;
    folderListViewModel.folderViewModels =
        folderListViewModel.folderViewModels =
            Map<String, List<FolderViewModel>>.from(folderViewModels);

    List<FolderModel> localModels = [];
    List<FolderModel> listModels = [];

    for (List<FolderViewModel> folderViewModelsFor in folderViewModels.values) {
      for (FolderViewModel folderViewModel in folderViewModelsFor) {
        FolderViewModel newModel =
            FolderViewModel.fromModel(folderViewModel.folderModel);
        newModel.hidden = newModel.folderModel.hidden = true;
        newModel.client = newModel.folderModel.client = 'test';
        localModels.add(newModel.folderModel);
      }
    }

    for (List<FolderViewModel> folderViewModelsFor
        in folderListViewModel.folderViewModels.values) {
      for (FolderViewModel folderViewModel in folderViewModelsFor) {
        folderViewModel.client = 'test';
        folderViewModel.hidden = true;
        listModels.add(folderViewModel.folderModel);
      }
    }

    localModels.sort((a, b) => a.id.compareTo(b.id));
    listModels.sort((a, b) => a.id.compareTo(b.id));
    expect(listEquals(localModels, listModels), false);
    folderListViewModel.refreshDataModel();
    listModels.clear();
    for (List<FolderViewModel> folderViewModels
        in folderListViewModel.folderViewModels.values) {
      for (FolderViewModel folderViewModel in folderViewModels) {
        listModels.add(folderViewModel.folderModel);
      }
    }
    listModels.sort((a, b) => a.id.compareTo(b.id));
    expect(listEquals(localModels, listModels), true);
  });

  test('refreshViewModel', () {
    FolderListViewModel folderListViewModel = FolderListViewModel();
    folderListViewModel.dataAccessLayer = dataAccessLayer;
    folderListViewModel.folderViewModels =
        Map<String, List<FolderViewModel>>.from(folderViewModels);
    List<FolderViewModel> localModels = [];
    List<FolderViewModel> listModels = [];

    for (List<FolderViewModel> folderViewModelsFor in folderViewModels.values) {
      for (FolderViewModel folderViewModel in folderViewModelsFor) {
        FolderViewModel newModel =
            FolderViewModel.fromModel(folderViewModel.folderModel);
        newModel.hidden = newModel.folderModel.hidden = true;
        newModel.client = newModel.folderModel.client = 'test';
        localModels.add(newModel);
      }
    }

    for (List<FolderViewModel> folderViewModelsFor
        in folderListViewModel.folderViewModels.values) {
      for (FolderViewModel folderViewModel in folderViewModelsFor) {
        folderViewModel.folderModel.client = 'test';
        folderViewModel.folderModel.hidden = true;
        listModels.add(folderViewModel);
      }
    }

    localModels.sort((a, b) => a.id.compareTo(b.id));
    listModels.sort((a, b) => a.id.compareTo(b.id));
    //expect(listEquals(localModels, listModels), false);

    folderListViewModel.refreshViewModel();
    listModels.clear();
    for (List<FolderViewModel> folderViewModels
        in folderListViewModel.folderViewModels.values) {
      for (FolderViewModel folderViewModel in folderViewModels) {
        listModels.add(folderViewModel);
      }
    }
    listModels.sort((a, b) => a.id.compareTo(b.id));
    expect(listEquals(localModels, listModels), true);
  });
}
