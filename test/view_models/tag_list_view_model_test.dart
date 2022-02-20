// Package imports:
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

// Project imports:
import 'package:nextcloud_password_client/models/tag_model.dart';
import 'package:nextcloud_password_client/utils/data_access_layer.dart';
import 'package:nextcloud_password_client/view_models/tag_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/tag_view_model.dart';
import '../shared.mocks.dart';

@GenerateMocks([DataAccessLayer])
void main() {
  MockDataAccessLayer dataAccessLayer = MockDataAccessLayer();
  List<TagViewModel> tagViewModels = [];
  for (TagModel tag in dataAccessLayer.loadTags()) {
    tagViewModels.add(TagViewModel.fromModel(tag));
  }
  test('initialize', () {
    // TagListViewModel tagListViewModel = TagListViewModel();
    // clearInteractions(dataAccessLayer);
    // tagListViewModel.dataAccessLayer = dataAccessLayer;
    // when(tagListViewModel.initialize()).thenAnswer((_) async {
    // expect(tagViewModels == tagListViewModel.tagViewModels, true);
    // verify(() => dataAccessLayer.loadFolder()).called(1);
    //});
  });
  test('loadModel', () {
    //  List<TagModel> folders = dataAccessLayer.loadTags();
    // expect(folders, dataAccessLayer.loadTags());
  });
  test('persistModel', () {});
  test('setTagViewModels', () {});
  test('getTagByLabel', () {});
  test('getTagById', () {});
  test('handleLOgout', () {});
  test('getFavoriteTags', () {});
  test('createTag', () {});
  test('getBodyForTagCreation', () {});
  test('showTag', () {});
  test('addTag', () {});
  test('deleteTag', () {});
  test('refreshDataModel', () {});
  test('refreshViewModel', () {});
}
