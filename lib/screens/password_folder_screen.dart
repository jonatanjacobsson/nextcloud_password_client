// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/menu_constants.dart';
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/widgets/folder_tree.dart';
import 'package:nextcloud_password_client/widgets/menu/selection_handler.dart';
import 'package:nextcloud_password_client/widgets/single_elements/skeleton_loader.dart';

/// The Nextcloud style app navigation pane: a "new password" button on top,
/// the navigation tree in the middle and the app settings pinned below.
Widget passwordFolderScreen(BuildContext context) {
  NcColors nc = context.ncColors;

  bool loading =
      context.watch<PasswordListViewModel>().passwordViewModels.isEmpty ||
          context.watch<ViewState>().hideData;

  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(10, 10, 10, 2),
        child: SizedBox(
          height: NcDimens.elementHeight,
          child: TextField(
            controller: TextFieldController.searchController,
            focusNode: TextFieldController.searchFocusNode,
            autofocus: true,
            onChanged: (value) {
              // the grid is not mounted while the initial data is loading
              if (context
                  .read<PasswordListViewModel>()
                  .passwordViewModels
                  .isEmpty) {
                return;
              }
              context
                  .read<PasswordListViewModel>()
                  .searchPasswords(context, value);
            },
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context)!.searchPassword,
              prefixIcon:
                  Icon(Icons.search, size: 18, color: nc.textMaxcontrast),
            ),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.add, size: 20),
                label: Text(
                  AppLocalizations.of(context)!.createPassword,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                ),
                onPressed: () =>
                    handleMenuItemSelection(context, createPassword),
              ),
            ),
            const SizedBox(width: 6),
            PopupMenuButton<String>(
              tooltip: AppLocalizations.of(context)!.folderMenu,
              onSelected: (value) => handleMenuItemSelection(context, value),
              icon: Icon(Icons.expand_more, color: nc.mainText),
              itemBuilder: (context) => <PopupMenuEntry<String>>[
                PopupMenuItem<String>(
                  value: createFolder,
                  child: ListTile(
                    leading: const Icon(Icons.create_new_folder_outlined),
                    title: Text(AppLocalizations.of(context)!.createFolder),
                  ),
                ),
                PopupMenuItem<String>(
                  value: createTag,
                  child: ListTile(
                    leading: const Icon(Icons.new_label_outlined),
                    title: Text(AppLocalizations.of(context)!.createTag),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      Expanded(
        child: loading ? const NavigationSkeleton() : createTree(context),
      ),
      Divider(height: 1, color: nc.border),
      Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => handleMenuItemSelection(context, settings),
          child: SizedBox(
            height: NcDimens.elementHeight,
            child: Row(
              children: [
                const SizedBox(width: 14),
                Icon(Icons.settings_outlined, size: 18, color: nc.mainText),
                const SizedBox(width: 10),
                Text(
                  AppLocalizations.of(context)!.settingsMenuItem,
                  style: TextStyle(fontSize: 14, color: nc.mainText),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}
