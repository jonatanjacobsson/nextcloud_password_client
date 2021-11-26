import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/models/tag_model.dart';
import 'package:nextcloud_password_client/utils/data_access_layer.dart';
import 'package:nextcloud_password_client/view_models/tag_view_model.dart';

class TagListViewModel extends ChangeNotifier {
  List<TagViewModel> _tagViewModels = [];

  TagListViewModel();

  List<TagViewModel> get tagViewModels => _tagViewModels;

  set tagViewModels(List<TagViewModel> tagViewModels) {
    _tagViewModels = tagViewModels;
    notifyListeners();
  }

  Future<void> initialize() async {
    loadTags();
  }

  void loadTags() {
    List<TagModel> models = DataAccessLayer.loadTags();
    for (TagModel tag in models) {
      tagViewModels.add(TagViewModel.fromModel(tag));
    }
    notifyListeners();
  }

  Future<void> persistTags() async {
    List<TagModel> models = [];
    for (TagViewModel tag in tagViewModels) {
      models.add(tag.tagModel);
    }
    DataAccessLayer.persistTags(models);
  }

  TagViewModel getTagById(String tagID) {
    TagViewModel model = TagViewModel();
    for (TagViewModel tag in _tagViewModels) {
      if (tag.id == tagID) {
        model = tag;
        break;
      }
    }
    return model;
  }

  void handleLogout() {
    _tagViewModels.clear();
  }

  List<TagViewModel> getFavoriteTags() {
    List<TagViewModel> tagViewModels = [];
    for (TagViewModel tagViewModel in _tagViewModels) {
      if (tagViewModel.favorite) {
        tagViewModels.add(tagViewModel);
      }
    }
    return tagViewModels;
  }
}
