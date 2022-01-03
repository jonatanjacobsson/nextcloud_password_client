import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/widgets/navigation_tree.dart';

Widget passwordFolderScreen(BuildContext context) {
  return context.watch<FolderListViewModel>().folderViewModels.isEmpty
      ? const CircularProgressIndicator()
      : createTree(context);
}
