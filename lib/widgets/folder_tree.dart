import 'package:flutter/material.dart';
import 'package:flutter_simple_treeview/flutter_simple_treeview.dart';
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:provider/provider.dart';

Widget createFolderTree(BuildContext context) {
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
        nodes: _createNodes(
          context.read<FolderListViewModel>().folderViewModels,
          apiRootFolder,
          context,
        ),
      ),
    ),
  );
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
    folder.label = 'root';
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
