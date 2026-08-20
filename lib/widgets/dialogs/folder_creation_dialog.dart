// Flutter imports:
// ignore_for_file: use_build_context_synchronously

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_view_model.dart';
import 'package:nextcloud_password_client/widgets/dropdowns/folder_selection_dropdown.dart';
import 'package:nextcloud_password_client/widgets/single_elements/general_text_input.dart';

// Project imports:
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';
import 'package:provider/provider.dart';

class FolderCreationDialog {
  static Future<void> showFolderCreationDialog(BuildContext context,
      {String parentFolderId = ''}) async {
    var folderSelectionDropdown = FolderSelectionDropDown();

    // preselect the parent when creating a subfolder from a folder's menu
    if (parentFolderId.isNotEmpty) {
      FolderViewModel parentFolder =
          context.read<FolderListViewModel>().getFolderById(parentFolderId);

      if (parentFolder.id.isNotEmpty) {
        folderSelectionDropdown.folder = parentFolder;
      }
    }

    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.createFolder),
          content: SizedBox(
            width: 400,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Label(AppLocalizations.of(context)!.folderName),
                  const SizedBox(height: NcDimens.baseline),
                  GeneralTextInput(TextFieldController.folderNameController),
                  const SizedBox(height: NcDimens.baseline * 3),
                  Label(AppLocalizations.of(context)!.subfolder),
                  const SizedBox(height: NcDimens.baseline),
                  folderSelectionDropdown,
                ],
              ),
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(AppLocalizations.of(context)!.cancel),
              onPressed: () {
                _closePopUp(context);
              },
            ),
            ElevatedButton(
              child: Text(AppLocalizations.of(context)!.create),
              onPressed: () {
                _createFolder(
                    context,
                    TextFieldController.folderNameController.text,
                    folderSelectionDropdown.folder.id);
              },
            ),
          ],
        );
      },
    );
  }
}

void _closePopUp(BuildContext context) {
  TextFieldController.folderNameController.clear();
  Navigator.of(context).pop();
}

void _createFolder(
    BuildContext context, String folderName, String parentFolder) async {
  FolderViewModel newFolder = FolderViewModel();
  KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
  newFolder.cseKey = keyChain.current;
  newFolder.cseType = keyChain.type;
  newFolder.label =
      keyChain.encrypt(folderName, newFolder.cseType, newFolder.cseKey);
  newFolder.parent = parentFolder;
  context.read<FolderListViewModel>().createFolder(context, newFolder);
  _closePopUp(context);
}
