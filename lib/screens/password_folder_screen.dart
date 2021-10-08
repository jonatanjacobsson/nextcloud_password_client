import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/provider/nextcloud_folder_provider.dart';
import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/views/widgets/folder_tree.dart';
import 'package:provider/provider.dart';

Widget passwordFolderScreen(BuildContext context) {
  NextcloudFolderProvider.retrieveFolders(context);

  return context.watch<FolderListViewModel>().folderViewModels.isEmpty
      ? const CircularProgressIndicator()
      : createFolderTree(context);
}
