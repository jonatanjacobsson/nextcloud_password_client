import 'package:flutter/material.dart';
import 'package:flutter_simple_treeview/flutter_simple_treeview.dart';
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/enums/security.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/tag_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/tag_view_model.dart';
import 'package:provider/provider.dart';

Widget createTree(BuildContext context) {
  final TreeController _treeController = TreeController(allNodesExpanded: true);
  final ScrollController _detailScrollController = ScrollController();
  final ScrollController _detailScrollController2 = ScrollController();
  return SingleChildScrollView(
    controller: _detailScrollController,
    scrollDirection: Axis.vertical,
    child: SingleChildScrollView(
      controller: _detailScrollController2,
      scrollDirection: Axis.horizontal,
      child: TreeView(
        treeController: _treeController,
        nodes: _createAllNodes(
          context.read<FolderListViewModel>().folderViewModels,
          apiRootFolder,
          context,
        ),
      ),
    ),
  );
}

List<TreeNode> _createAllNodes(
    Map<String, List<FolderViewModel>> folderViewModels,
    String apiRootFolder,
    BuildContext context) {
  List<TreeNode> allNodes = [];
  allNodes.add(TreeNode(
      content: OutlinedButton(
          onPressed: () {
            context.read<ViewState>().selectedFolder = apiRootFolder;
            context
                .read<PasswordListViewModel>()
                .setPasswordsByFolder(context, apiRootFolder);
          },
          child: const Text("all"),
          key: const Key("all"))));
  allNodes.addAll(_createNodes(folderViewModels, apiRootFolder, context));
  allNodes.add(TreeNode(
      children: _getFavoriteNodes(context),
      content: OutlinedButton(
          onPressed: () {
            context.read<PasswordListViewModel>().setFavoritePasswords(context);
          },
          child: const Text("favorite"),
          key: const Key("favorite"))));

  allNodes.add(TreeNode(
      children: _getShareNodes(context),
      content: OutlinedButton(
          onPressed: () {
            context.read<PasswordListViewModel>().setFavoritePasswords(context);
          },
          child: const Text("shares"),
          key: const Key("shares"))));

  allNodes.add(TreeNode(
      children: _getTagNodes(context),
      content: OutlinedButton(
          onPressed: () {
            context.read<PasswordListViewModel>().setFavoritePasswords(context);
          },
          child: const Text("tags"),
          key: const Key("tags"))));

  allNodes.add(TreeNode(
      children: _getSecurityNodes(context),
      content: OutlinedButton(
          onPressed: () {
            context.read<PasswordListViewModel>().setFavoritePasswords(context);
          },
          child: const Text("security"),
          key: const Key("security"))));

  return allNodes;
}

_getSecurityNodes(BuildContext context) {
  List<TreeNode> treeNodes = [];
  treeNodes.add(TreeNode(
      content: OutlinedButton(
          onPressed: () {
            context
                .read<PasswordListViewModel>()
                .setSecurePasswords(context, Security.secure);
          },
          child: const Text("secure"),
          key: const Key("secure"))));
  treeNodes.add(TreeNode(
      content: OutlinedButton(
          onPressed: () {
            context
                .read<PasswordListViewModel>()
                .setSecurePasswords(context, Security.weak);
          },
          child: const Text("weak"),
          key: const Key("weak"))));
  treeNodes.add(TreeNode(
      content: OutlinedButton(
          onPressed: () {
            context
                .read<PasswordListViewModel>()
                .setSecurePasswords(context, Security.breached);
          },
          child: const Text("breached"),
          key: const Key("breached"))));
  return treeNodes;
}

_getTagNodes(BuildContext context) {
  List<TreeNode> treeNodes = [];
  for (TagViewModel tagViewModel
      in context.read<TagListViewModel>().tagViewModels) {
    treeNodes.add(TreeNode(
      content: OutlinedButton(
          onPressed: () {
            context
                .read<PasswordListViewModel>()
                .setPasswordsByTag(context, tagViewModel.id);
          },
          child: Text(context
              .read<ConfigViewModel>()
              .keyChain
              .decrypt(tagViewModel.cseKey, tagViewModel.label))),
    ));
  }
  return treeNodes;
}

List<TreeNode> _getShareNodes(BuildContext context) {
  List<TreeNode> treeNodes = [];
  treeNodes.add(TreeNode(
      content: OutlinedButton(
    onPressed: () {
      context.read<PasswordListViewModel>().setPasswordsByShare(context, false);
    },
    child: Text("shared with you"),
  )));
  treeNodes.add(TreeNode(
      content: OutlinedButton(
    onPressed: () {
      context.read<PasswordListViewModel>().setPasswordsByShare(context, true);
    },
    child: Text("shared by you"),
  )));
  return treeNodes;
}

List<TreeNode> _getFavoriteNodes(BuildContext context) {
  List<TreeNode> treeNodes = [];
  List<FolderViewModel> folderViewModels =
      context.read<FolderListViewModel>().getFavoriteFolder();
  List<TagViewModel> tagViewModels =
      context.read<TagListViewModel>().getFavoriteTags();
  for (FolderViewModel folderViewModel in folderViewModels) {
    treeNodes.add(TreeNode(
      content: OutlinedButton(
          onPressed: () {
            context.read<ViewState>().selectedFolder = folderViewModel.id;
            context
                .read<PasswordListViewModel>()
                .setPasswordsByFolder(context, folderViewModel.id);
          },
          child: Text(context
              .read<ConfigViewModel>()
              .keyChain
              .decrypt(folderViewModel.cseKey, folderViewModel.label))),
    ));
  }
  for (TagViewModel tagViewModel in tagViewModels) {
    treeNodes.add(TreeNode(
      content: OutlinedButton(
          onPressed: () {
            context
                .read<PasswordListViewModel>()
                .setPasswordsByTag(context, tagViewModel.id);
          },
          child: Text(context
              .read<ConfigViewModel>()
              .keyChain
              .decrypt(tagViewModel.cseKey, tagViewModel.label))),
    ));
  }
  return treeNodes;
}

List<TreeNode> _createNodes(Map<String, List<FolderViewModel>> folderMap,
    String currentFolder, BuildContext context) {
  List<TreeNode> currentLevelNodes = [];
  if (folderMap.containsKey(currentFolder)) {
    for (var folder in folderMap[currentFolder]!) {
      currentLevelNodes.addAll(_createNodes(folderMap, folder.id, context));
    }
  }
  FolderViewModel folder =
      context.read<FolderListViewModel>().getFolderById(currentFolder);
  if (folder.id.isEmpty) {
    folder.id = apiRootFolder;
    folder.label = 'Folder';
  }
  return [
    TreeNode(
      children: currentLevelNodes,
      content: OutlinedButton(
          onPressed: () {
            context.read<ViewState>().selectedFolder = currentFolder;
            context
                .read<PasswordListViewModel>()
                .setPasswordsByFolder(context, currentFolder);
          },
          child: Text(context
              .read<ConfigViewModel>()
              .keyChain
              .decrypt(folder.cseKey, folder.label))),
      key: Key(folder.id),
    )
  ];
}
