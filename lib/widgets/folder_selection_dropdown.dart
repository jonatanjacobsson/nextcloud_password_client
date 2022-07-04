// Flutter imports:
// ignore_for_file: library_private_types_in_public_api

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/view_models/config_view_model.dart';

class FolderSelctionDropDown extends StatefulWidget {
  const FolderSelctionDropDown({Key? key}) : super(key: key);

  @override
  _FolderSelctionDropDownState createState() => _FolderSelctionDropDownState();
}

class _FolderSelctionDropDownState extends State<FolderSelctionDropDown> {
  @override
  Widget build(BuildContext context) {
    PasswordViewModel password = context
        .read<PasswordListViewModel>()
        .getPasswordById(context.read<ViewState>().selectedPassword);
    FolderViewModel folder =
        context.read<FolderListViewModel>().getFolderById(password.folder);

    return DropdownButton(
        value: folder,
        items: createFolderItems(context),
        onChanged: (value) {
          setState(() {
            folder = value as FolderViewModel;
            password.folder = folder.id;
          });
        });
  }
}

List<DropdownMenuItem<FolderViewModel>> createFolderItems(
    BuildContext context) {
  List<DropdownMenuItem<FolderViewModel>> dropdDownItems = [];
  KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
  for (List<FolderViewModel> folderViewModels
      in context.read<FolderListViewModel>().folderViewModels.values) {
    for (FolderViewModel folderViewModel in folderViewModels) {
      dropdDownItems.add(DropdownMenuItem(
        value: folderViewModel,
        child: Text(
            keyChain.decrypt(folderViewModel.cseKey, folderViewModel.label)),
      ));
    }
  }
  return dropdDownItems;
}
