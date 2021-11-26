import 'package:flutter/material.dart';
import 'package:flutter_simple_treeview/flutter_simple_treeview.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/enums/nodes.dart';
import 'package:nextcloud_password_client/enums/security.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/tag_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/tag_view_model.dart';
import 'package:provider/provider.dart';

Widget createTree(BuildContext context) {
  final TreeController _treeController =
      TreeController(allNodesExpanded: false);
  final ScrollController _detailScrollController = ScrollController();
  final ScrollController _detailScrollController2 = ScrollController();
  SingleChildScrollView singleChildScrollView = SingleChildScrollView(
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
  ViewState viewState = context.read<ViewState>();
  switch (viewState.selectedNode) {
    case Nodes.folder:
      _treeController.expandNode(Key(viewState.selectedFolder));
      break;
    case Nodes.favorite:
      _treeController.expandNode(const Key('favorite'));
      if (viewState.selectedFolder.isNotEmpty) {
        _treeController.expandNode(Key(viewState.selectedFolder + 'favorite'));
      } else if (viewState.selectedTag.isNotEmpty) {
        _treeController.expandNode(Key(viewState.selectedTag + 'favorite'));
      }
      break;
    case Nodes.shared:
      _treeController.expandNode(const Key("shares"));
      break;
    case Nodes.tag:
      _treeController.expandNode(const Key('tags'));
      break;
    case Nodes.security:
      _treeController.expandNode(const Key('security'));
      break;
    case Nodes.all:
      break;
    case Nodes.recent:
      break;
  }
  return singleChildScrollView;
}

List<TreeNode> _createAllNodes(
    Map<String, List<FolderViewModel>> folderViewModels,
    String apiRootFolder,
    BuildContext context) {
  List<TreeNode> allNodes = [];
  allNodes.add(TreeNode(
      content: OutlinedButton(
          onPressed: () {
            ViewState viewState = context.read<ViewState>();
            viewState.selectedFolder = apiRootFolder;
            viewState.selectedPassword = '';
            viewState.selectedFavorite = '';
            viewState.sharedByYou = true;
            viewState.selectedSecurity = Security.secure;
            viewState.selectedTag = '';
            viewState.selectedNode = Nodes.all;
            viewState.persistViewState();
            context
                .read<PasswordListViewModel>()
                .setPasswordsByFolder(context, apiRootFolder);
          },
          child: Row(
              children: const [Icon(MdiIcons.earth), Text("all")],
              mainAxisSize: MainAxisSize.min),
          key: const Key("all"))));
  allNodes.addAll(_createFolders(folderViewModels, apiRootFolder, context));
  allNodes.add(TreeNode(
      content: OutlinedButton(
          onPressed: () {
            ViewState viewState = context.read<ViewState>();
            viewState.selectedFolder = '';
            viewState.selectedPassword = '';
            viewState.selectedFavorite = '';
            viewState.sharedByYou = true;
            viewState.selectedSecurity = Security.secure;
            viewState.selectedTag = '';
            viewState.selectedNode = Nodes.recent;
            viewState.persistViewState();
            context.read<PasswordListViewModel>().setRecentPasswords(context);
          },
          child: Row(
              children: const [Icon(Icons.timelapse_rounded), Text("recent")],
              mainAxisSize: MainAxisSize.min),
          key: const Key("recent"))));

  allNodes.add(TreeNode(
      children: _getFavoriteNodes(context),
      content: OutlinedButton(
          onPressed: () {},
          child: Row(
              children: const [Icon(Icons.star), Text("favorite")],
              mainAxisSize: MainAxisSize.min),
          key: const Key("favorite"))));

  allNodes.add(TreeNode(
      children: _getShareNodes(context),
      content: OutlinedButton(
          onPressed: () {},
          child: Row(
              children: const [Icon(Icons.share), Text("shares")],
              mainAxisSize: MainAxisSize.min),
          key: const Key("shares"))));

  allNodes.add(TreeNode(
      children: _getTagNodes(context),
      content: OutlinedButton(
          onPressed: () {},
          child: Row(
              children: const [Icon(MdiIcons.tagMultiple), Text("tags")],
              mainAxisSize: MainAxisSize.min),
          key: const Key("tags"))));

  allNodes.add(TreeNode(
      children: _getSecurityNodes(context),
      content: OutlinedButton(
          onPressed: () {},
          child: Row(
              children: const [Icon(MdiIcons.shieldHalfFull), Text("security")],
              mainAxisSize: MainAxisSize.min),
          key: const Key("security"))));

  return allNodes;
}

_getSecurityNodes(BuildContext context) {
  List<TreeNode> treeNodes = [];
  treeNodes.add(TreeNode(
      content: OutlinedButton(
          onPressed: () {
            ViewState viewState = context.read<ViewState>();
            viewState.selectedFolder = '';
            viewState.selectedPassword = '';
            viewState.selectedFavorite = '';
            viewState.sharedByYou = true;
            viewState.selectedSecurity = Security.secure;
            viewState.selectedTag = '';
            viewState.selectedNode = Nodes.security;
            context
                .read<PasswordListViewModel>()
                .setSecurePasswords(context, Security.secure);
          },
          child: Row(children: const [
            Icon(MdiIcons.shieldHalfFull, color: Colors.green),
            Text("secure")
          ], mainAxisSize: MainAxisSize.min),
          key: const Key("secure"))));
  treeNodes.add(TreeNode(
      content: OutlinedButton(
          onPressed: () {
            ViewState viewState = context.read<ViewState>();
            viewState.selectedFolder = '';
            viewState.selectedPassword = '';
            viewState.selectedFavorite = '';
            viewState.sharedByYou = true;
            viewState.selectedSecurity = Security.weak;
            viewState.selectedTag = '';
            viewState.selectedNode = Nodes.security;
            context
                .read<PasswordListViewModel>()
                .setSecurePasswords(context, Security.weak);
          },
          child: Row(children: const [
            Icon(MdiIcons.shieldHalfFull, color: Colors.amber),
            Text("weak")
          ], mainAxisSize: MainAxisSize.min),
          key: const Key("weak"))));
  treeNodes.add(TreeNode(
      content: OutlinedButton(
          onPressed: () {
            ViewState viewState = context.read<ViewState>();
            viewState.selectedFolder = '';
            viewState.selectedPassword = '';
            viewState.selectedFavorite = '';
            viewState.sharedByYou = true;
            viewState.selectedSecurity = Security.breached;
            viewState.selectedTag = '';
            viewState.selectedNode = Nodes.security;
            context
                .read<PasswordListViewModel>()
                .setSecurePasswords(context, Security.breached);
          },
          child: Row(children: const [
            Icon(MdiIcons.shieldHalfFull, color: Colors.red),
            Text("breached")
          ], mainAxisSize: MainAxisSize.min),
          key: const Key("breached"))));
  return treeNodes;
}

_getTagNodes(BuildContext context) {
  KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
  List<TreeNode> treeNodes = [];
  for (TagViewModel tagViewModel
      in context.read<TagListViewModel>().tagViewModels) {
    treeNodes.add(TreeNode(
        content: OutlinedButton(
            onPressed: () {
              ViewState viewState = context.read<ViewState>();
              viewState.selectedFolder = '';
              viewState.selectedPassword = '';
              viewState.selectedFavorite = '';
              viewState.sharedByYou = true;
              viewState.selectedSecurity = Security.secure;
              viewState.selectedTag = tagViewModel.id;
              viewState.selectedNode = Nodes.tag;
              context
                  .read<PasswordListViewModel>()
                  .setPasswordsByTag(context, tagViewModel.id);
            },
            child: Row(children: [
              Icon(MdiIcons.tag,
                  color: Color(int.parse(keyChain
                      .decrypt(tagViewModel.cseKey, tagViewModel.color)
                      .replaceFirst('#', '0xff')))),
              Text(keyChain.decrypt(tagViewModel.cseKey, tagViewModel.label))
            ], mainAxisSize: MainAxisSize.min),
            key: Key(tagViewModel.id))));
  }
  return treeNodes;
}

List<TreeNode> _getShareNodes(BuildContext context) {
  List<TreeNode> treeNodes = [];
  treeNodes.add(TreeNode(
      content: OutlinedButton(
          onPressed: () {
            context
                .read<PasswordListViewModel>()
                .setPasswordsByShare(context, false);
            ViewState viewState = context.read<ViewState>();
            viewState.selectedFolder = '';
            viewState.selectedPassword = '';
            viewState.selectedFavorite = '';
            viewState.sharedByYou = true;
            viewState.selectedSecurity = Security.secure;
            viewState.selectedTag = '';
            viewState.selectedNode = Nodes.shared;
          },
          child: Row(
              children: const [Icon(Icons.share), Text("shared with you")],
              mainAxisSize: MainAxisSize.min),
          key: const Key("shared with you"))));
  treeNodes.add(TreeNode(
      content: OutlinedButton(
          onPressed: () {
            context
                .read<PasswordListViewModel>()
                .setPasswordsByShare(context, true);
            ViewState viewState = context.read<ViewState>();
            viewState.selectedFolder = '';
            viewState.selectedPassword = '';
            viewState.selectedFavorite = '';
            viewState.sharedByYou = true;
            viewState.selectedSecurity = Security.secure;
            viewState.selectedTag = '';
            viewState.selectedNode = Nodes.shared;
          },
          child: Row(
              children: const [Icon(Icons.share), Text("shared by you")],
              mainAxisSize: MainAxisSize.min),
          key: const Key("shared by you"))));
  return treeNodes;
}

List<TreeNode> _getFavoriteNodes(BuildContext context) {
  List<TreeNode> treeNodes = [];
  List<FolderViewModel> folderViewModels =
      context.read<FolderListViewModel>().getFavoriteFolder();
  List<TagViewModel> tagViewModels =
      context.read<TagListViewModel>().getFavoriteTags();
  KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
  treeNodes.add(TreeNode(
      content: OutlinedButton(
          onPressed: () {
            ViewState viewState = context.read<ViewState>();
            viewState.selectedFolder = '';
            viewState.selectedPassword = '';
            viewState.selectedFavorite = '';
            viewState.sharedByYou = true;
            viewState.selectedSecurity = Security.secure;
            viewState.selectedTag = '';
            viewState.selectedNode = Nodes.favorite;
            context.read<PasswordListViewModel>().setFavoritePasswords(context);
          },
          child: Row(
              children: const [Icon(Icons.vpn_key), Text('passwords')],
              mainAxisSize: MainAxisSize.min)),
      key: const Key('favorite_passwords')));
  for (FolderViewModel folderViewModel in folderViewModels) {
    treeNodes.add(TreeNode(
        content: OutlinedButton(
            onPressed: () {
              ViewState viewState = context.read<ViewState>();
              viewState.selectedFolder = folderViewModel.id;
              viewState.selectedPassword = '';
              viewState.selectedFavorite = '';
              viewState.sharedByYou = true;
              viewState.selectedSecurity = Security.secure;
              viewState.selectedTag = '';
              viewState.selectedNode = Nodes.favorite;
              context
                  .read<PasswordListViewModel>()
                  .setPasswordsByFolder(context, folderViewModel.id);
            },
            child: Row(children: [
              const Icon(Icons.folder),
              Text(context
                  .read<ConfigViewModel>()
                  .keyChain
                  .decrypt(folderViewModel.cseKey, folderViewModel.label))
            ], mainAxisSize: MainAxisSize.min)),
        key: Key(folderViewModel.id + "favorite")));
  }
  for (TagViewModel tagViewModel in tagViewModels) {
    treeNodes.add(TreeNode(
        content: OutlinedButton(
            onPressed: () {
              ViewState viewState = context.read<ViewState>();
              viewState.selectedFolder = '';
              viewState.selectedPassword = '';
              viewState.selectedFavorite = '';
              viewState.sharedByYou = true;
              viewState.selectedSecurity = Security.secure;
              viewState.selectedTag = tagViewModel.id;
              viewState.selectedNode = Nodes.favorite;
              context
                  .read<PasswordListViewModel>()
                  .setPasswordsByTag(context, tagViewModel.id);
            },
            child: Row(children: [
              Icon(MdiIcons.tag,
                  color: Color(int.parse(keyChain
                      .decrypt(tagViewModel.cseKey, tagViewModel.color)
                      .replaceFirst('#', '0xff')))),
              Text(keyChain.decrypt(tagViewModel.cseKey, tagViewModel.label))
            ], mainAxisSize: MainAxisSize.min),
            key: Key(tagViewModel.id + "favorite"))));
  }
  return treeNodes;
}

List<TreeNode> _createFolders(Map<String, List<FolderViewModel>> folderMap,
    String currentFolder, BuildContext context) {
  List<TreeNode> currentLevelNodes = [];
  if (folderMap.containsKey(currentFolder)) {
    for (var folder in folderMap[currentFolder]!) {
      currentLevelNodes.addAll(_createFolders(folderMap, folder.id, context));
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
            ViewState viewState = context.read<ViewState>();
            viewState.selectedFolder = currentFolder;
            viewState.selectedPassword = '';
            viewState.selectedFavorite = '';
            viewState.sharedByYou = true;
            viewState.selectedSecurity = Security.secure;
            viewState.selectedTag = '';
            viewState.selectedNode = Nodes.folder;
            context
                .read<PasswordListViewModel>()
                .setPasswordsByFolder(context, currentFolder);
          },
          child: Row(children: [
            const Icon(Icons.folder),
            Text(context
                .read<ConfigViewModel>()
                .keyChain
                .decrypt(folder.cseKey, folder.label))
          ], mainAxisSize: MainAxisSize.min),
          key: Key(folder.id),
        ))
  ];
}
