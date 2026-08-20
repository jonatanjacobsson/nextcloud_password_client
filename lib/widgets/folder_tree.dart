// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:flutter_simple_treeview/flutter_simple_treeview.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:nextcloud_password_client/widgets/dialogs/folder_creation_dialog.dart';
import 'package:nextcloud_password_client/widgets/dialogs/folder_editing_dialog.dart';
import 'package:nextcloud_password_client/widgets/dialogs/tag_editing_dialog.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/constants/folder_keys.dart';
import 'package:nextcloud_password_client/constants/widget_constants.dart';
import 'package:nextcloud_password_client/enums/nodes.dart';
import 'package:nextcloud_password_client/enums/security.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/view_models/tag_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/tag_view_model.dart';
import 'package:nextcloud_password_client/widgets/favorite_button.dart';

Widget createTree(BuildContext context) {
  final TreeController treeController = TreeController(allNodesExpanded: false);
  final ScrollController detailScrollController = ScrollController();

  SingleChildScrollView singleChildScrollView = SingleChildScrollView(
    controller: detailScrollController,
    scrollDirection: Axis.vertical,
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
    child: TreeView(
      iconSize: 18,
      indent: 16,
      treeController: treeController,
      nodes: _createAllNodes(
        context.watch<FolderListViewModel>().folderViewModels,
        apiRootFolder,
        context,
      ),
    ),
  );

  ViewState viewState = context.read<ViewState>();
  FolderListViewModel folderListViewModel = context.read<FolderListViewModel>();
  List<String> parentFolders = [];

  switch (viewState.selectedNode) {
    case Nodes.folder:
      parentFolders =
          folderListViewModel.getParentFolders(viewState.selectedFolder);
      treeController.expandNode(const ValueKey(apiRootFolder));

      for (String folder in parentFolders) {
        treeController.expandNode(ValueKey(folder));
      }
      break;

    case Nodes.favorite:
      treeController.expandNode(const ValueKey('favorite'));

      if (viewState.selectedFolder.isNotEmpty) {
        parentFolders =
            folderListViewModel.getParentFolders(viewState.selectedFolder);
        treeController
            .expandNode(ValueKey('${viewState.selectedFolder}favorite'));
      } else if (viewState.selectedTag.isNotEmpty) {
        treeController.expandNode(ValueKey('${viewState.selectedTag}favorite'));
      }

      break;

    case Nodes.shared:
      treeController.expandNode(const ValueKey("shares"));
      break;

    case Nodes.tag:
      treeController.expandNode(const ValueKey('tags'));
      break;

    case Nodes.security:
      treeController.expandNode(const ValueKey('security'));
      break;

    case Nodes.all:
      break;

    case Nodes.recent:
      break;
  }

  return singleChildScrollView;
}

bool _isSelected(BuildContext context, String id) {
  ViewState viewState = context.read<ViewState>();

  return id == viewState.selectedFavorite ||
      (id == favoritePasswords &&
          viewState.selectedNode == Nodes.favorite &&
          viewState.selectedTag.isEmpty) ||
      (id == apiRootFolder && viewState.selectedNode == Nodes.all) ||
      (id == viewState.selectedFolder &&
              viewState.selectedNode == Nodes.folder) &&
          viewState.selectedFolder != apiRootFolder ||
      id == viewState.selectedPassword ||
      id == viewState.selectedTag ||
      (id == recent && viewState.selectedNode == Nodes.recent) ||
      (id == sharedWithYou &&
          viewState.selectedNode == Nodes.shared &&
          viewState.sharedByYou == false) ||
      (id == sharedByYou &&
          viewState.selectedNode == Nodes.shared &&
          viewState.sharedByYou == true) ||
      (id == secure &&
          viewState.selectedNode == Nodes.security &&
          viewState.selectedSecurity == Security.secure) ||
      (id == weak &&
          viewState.selectedNode == Nodes.security &&
          viewState.selectedSecurity == Security.weak) ||
      (id == breached &&
          viewState.selectedNode == Nodes.security &&
          viewState.selectedSecurity == Security.breached);
}

/// One Nextcloud style app-navigation entry: a pill shaped row with icon,
/// label, counter badge and an optional actions menu.
Widget _navItem(
  BuildContext context, {
  required Icon icon,
  required String id,
  required String label,
  String? count,
  required String type,
  VoidCallback? onTap,
  FavoriteIcon? favIcon,
}) {
  NcColors nc = context.ncColors;
  bool selected = _isSelected(context, id);
  bool hasCount = count != null && count.isNotEmpty && count != 'null';

  Widget item({bool dropHover = false}) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(NcDimens.radiusElement),
      hoverColor: nc.backgroundHover,
      child: Container(
        height: NcDimens.elementHeight,
        padding: const EdgeInsets.only(left: 10, right: 4),
        decoration: BoxDecoration(
          color: dropHover
              ? nc.primaryLightHover
              : selected
                  ? nc.primaryLight
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(NcDimens.radiusElement),
          border: Border.all(
            color: dropHover ? nc.primaryElement : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            // active indicator stripe, like NcAppNavigationItem
            Container(
              width: 3,
              height: NcDimens.elementHeight - 12,
              margin: const EdgeInsets.only(right: 7),
              decoration: BoxDecoration(
                color:
                    selected ? nc.primaryElement : Colors.transparent,
                borderRadius: BorderRadius.circular(NcDimens.radiusPill),
              ),
            ),
            IconTheme(
              data: IconThemeData(size: 18, color: nc.mainText),
              child: icon,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  color: nc.mainText,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
            const SizedBox(width: 10),
            if (hasCount)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: selected
                      ? nc.mainBackground.withValues(alpha: 0.7)
                      : nc.backgroundDark,
                  borderRadius: BorderRadius.circular(NcDimens.radiusPill),
                ),
                child: Text(
                  count,
                  style:
                      TextStyle(fontSize: 12, color: nc.textMaxcontrast),
                ),
              ),
            ?favIcon,
            _nodeMenubutton(context, id, type),
          ],
        ),
      ),
    ),
  );

  // folders (and the root "all" entry) accept passwords dragged
  // from the list
  if (type == folder || type == root) {
    // Expanded is valid here: the tree places the content directly
    // into a Row, and this makes the item fill the pane width so the
    // trailing actions align at the right edge.
    return Expanded(
      child: DragTarget<String>(
        onWillAcceptWithDetails: (details) {
          PasswordViewModel password = context
              .read<PasswordListViewModel>()
              .getPasswordById(details.data);
          String targetFolder = type == root ? apiRootFolder : id;

          return password.id.isNotEmpty && password.folder != targetFolder;
        },
        onAcceptWithDetails: (details) => _movePasswordToFolder(
            context, details.data, type == root ? apiRootFolder : id),
        builder: (context, candidates, rejected) =>
            item(dropHover: candidates.isNotEmpty),
      ),
    );
  }

  return Expanded(child: item());
}

/// Moves a password into another folder: updates it on the server and
/// reassigns it locally, exactly like changing the folder in the edit dialog.
void _movePasswordToFolder(
    BuildContext context, String passwordId, String folderId) {
  PasswordViewModel password =
      context.read<PasswordListViewModel>().getPasswordById(passwordId);

  if (password.id.isEmpty || password.folder == folderId) {
    return;
  }

  password.folder = folderId;
  password.refreshDataModel();
  password.updatePassword(context);
}

Widget _nodeMenubutton(BuildContext context, String id, String type) {
  NcColors nc = context.ncColors;

  PopupMenuButton<String>? menu;

  switch (type) {
    case folder:
      if (id != apiRootFolder) {
        menu = PopupMenuButton<String>(
          tooltip: AppLocalizations.of(context)!.folderMenu,
          icon: Icon(Icons.more_horiz, size: 18, color: nc.textMaxcontrast),
          onSelected: (value) => {
            if (value == 'deleteFolder')
              {
                context
                    .read<FolderListViewModel>()
                    .delete(context, folderId: id)
              }
            else if (value == 'editFolder')
              {FolderEditingDialogue.showFolderEditingDialogue(context, id)}
            else if (value == 'createFolder')
              {
                FolderCreationDialog.showFolderCreationDialog(context,
                    parentFolderId: id)
              }
          },
          itemBuilder: (context) => <PopupMenuEntry<String>>[
            PopupMenuItem<String>(
              value: 'createFolder',
              child: ListTile(
                leading:
                    const Icon(Icons.create_new_folder_outlined, size: 20),
                title: Text(AppLocalizations.of(context)!.createFolder),
              ),
            ),
            PopupMenuItem<String>(
              value: 'editFolder',
              child: ListTile(
                leading: const Icon(Icons.edit_outlined, size: 20),
                title: Text(AppLocalizations.of(context)!.editFolder),
              ),
            ),
            PopupMenuItem<String>(
              value: 'deleteFolder',
              child: ListTile(
                leading: const Icon(Icons.delete_outline, size: 20),
                title: Text(AppLocalizations.of(context)!.deleteFolder),
              ),
            ),
          ],
        );
      }
      break;

    case tags:
      TagListViewModel tagListViewModel;
      TagViewModel tagViewModel;
      menu = PopupMenuButton<String>(
        tooltip: AppLocalizations.of(context)!.tagMenu,
        icon: Icon(Icons.more_horiz, size: 18, color: nc.textMaxcontrast),
        onSelected: (value) => {
          if (value == 'deleteTag')
            {
              tagListViewModel = context.read<TagListViewModel>(),
              tagViewModel = tagListViewModel.getTagById(id),
              // deleteTag also performs the server side deletion
              tagListViewModel.deleteTag(tag: tagViewModel),
              context.read<PasswordListViewModel>().removeTag(tagViewModel)
            }
          else if (value == 'editTag')
            {TagEditingDialog.showTagEditingDialog(context, id)}
        },
        itemBuilder: (context) => <PopupMenuEntry<String>>[
          PopupMenuItem<String>(
            value: 'editTag',
            child: ListTile(
              leading: const Icon(Icons.edit_outlined, size: 20),
              title: Text(AppLocalizations.of(context)!.editTag),
            ),
          ),
          PopupMenuItem<String>(
            value: 'deleteTag',
            child: ListTile(
              leading: const Icon(Icons.delete_outline, size: 20),
              title: Text(AppLocalizations.of(context)!.deleteTag),
            ),
          ),
        ],
      );
      break;

    default:
      break;
  }

  return menu ?? const SizedBox.shrink();
}

List<TreeNode> _createAllNodes(
    Map<String, List<FolderViewModel>> folderViewModels,
    String apiRootFolder,
    BuildContext context) {
  List<TreeNode> allNodes = [];
  allNodes.add(
    TreeNode(
      content: _navItem(
        context,
        icon: Icon(MdiIcons.earth),
        id: apiRootFolder,
        label: AppLocalizations.of(context)!.all,
        count:
            '${context.read<PasswordListViewModel>().numberOfFolderPasswords[apiRootFolder]}',
        type: root,
        onTap: () {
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
      ),
      key: const ValueKey(root),
    ),
  );
  allNodes
      .addAll(_createFolders(folderViewModels, apiRootFolder, context, false));
  allNodes.add(
    TreeNode(
      content: _navItem(
        context,
        icon: const Icon(Icons.history),
        id: recent,
        label: AppLocalizations.of(context)!.recent,
        type: recent,
        onTap: () {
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
      ),
      key: const ValueKey(recent),
    ),
  );

  allNodes.add(
    TreeNode(
      children: _getFavoriteNodes(context),
      content: _navItem(
        context,
        icon: const Icon(Icons.star_outline),
        id: favorites,
        label: AppLocalizations.of(context)!.favorites,
        type: favorites,
      ),
      key: const ValueKey(favorites),
    ),
  );

  allNodes.add(
    TreeNode(
      children: _getShareNodes(context),
      content: _navItem(
        context,
        icon: const Icon(Icons.share_outlined),
        id: shares,
        label: AppLocalizations.of(context)!.shared,
        type: shares,
      ),
      key: const ValueKey(shares),
    ),
  );

  allNodes.add(
    TreeNode(
      children: _getTagNodes(
          context, context.read<TagListViewModel>().tagViewModels, false),
      content: _navItem(
        context,
        icon: Icon(MdiIcons.tagMultipleOutline),
        id: tags,
        label: AppLocalizations.of(context)!.tags,
        type: tagsRoot,
      ),
      key: const ValueKey(tags),
    ),
  );

  allNodes.add(
    TreeNode(
      children: _getSecurityNodes(context),
      content: _navItem(
        context,
        icon: Icon(MdiIcons.shieldHalfFull),
        id: security,
        label: AppLocalizations.of(context)!.security,
        type: security,
      ),
      key: const ValueKey(security),
    ),
  );

  return allNodes;
}

List<TreeNode> _getSecurityNodes(BuildContext context) {
  NcColors nc = context.ncColors;
  List<TreeNode> treeNodes = [];

  void selectSecurity(Security security) {
    ViewState viewState = context.read<ViewState>();
    viewState.selectedFolder = '';
    viewState.selectedPassword = '';
    viewState.selectedFavorite = '';
    viewState.sharedByYou = true;
    viewState.selectedSecurity = security;
    viewState.selectedTag = '';
    viewState.selectedNode = Nodes.security;
    viewState.persistViewState();
    context
        .read<PasswordListViewModel>()
        .setSecurePasswords(context, security);
  }

  treeNodes.add(
    TreeNode(
      content: _navItem(
        context,
        icon: Icon(MdiIcons.shieldHalfFull, color: nc.success),
        id: secure,
        label: AppLocalizations.of(context)!.secure,
        count:
            '${context.read<PasswordListViewModel>().numberOfSecurePasswords}',
        type: secure,
        onTap: () => selectSecurity(Security.secure),
      ),
      key: const ValueKey(secure),
    ),
  );
  treeNodes.add(
    TreeNode(
      content: _navItem(
        context,
        icon: Icon(MdiIcons.shieldHalfFull, color: nc.warning),
        id: weak,
        label: AppLocalizations.of(context)!.weak,
        count: '${context.read<PasswordListViewModel>().numberOfWeakPasswords}',
        type: weak,
        onTap: () => selectSecurity(Security.weak),
      ),
      key: const ValueKey(weak),
    ),
  );
  treeNodes.add(
    TreeNode(
      content: _navItem(
        context,
        icon: Icon(MdiIcons.shieldHalfFull, color: nc.error),
        id: breached,
        label: AppLocalizations.of(context)!.breached,
        count:
            '${context.read<PasswordListViewModel>().numberOfBreachedPasswords}',
        type: breached,
        onTap: () => selectSecurity(Security.breached),
      ),
      key: const ValueKey(breached),
    ),
  );
  return treeNodes;
}

List<TreeNode> _getTagNodes(
    BuildContext context, List<TagViewModel> tagsModels, bool favorite) {
  KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
  List<TreeNode> treeNodes = [];
  for (TagViewModel tagViewModel in tagsModels) {
    treeNodes.add(
      TreeNode(
        content: _navItem(
          context,
          icon: Icon(
            MdiIcons.tag,
            color: Color(
              int.parse(
                keyChain
                    .decrypt(tagViewModel.cseKey, tagViewModel.color)
                    .replaceFirst(colorHashTag, colorPrefix),
              ),
            ),
          ),
          id: tagViewModel.id,
          label: keyChain.decrypt(tagViewModel.cseKey, tagViewModel.label),
          count:
              '${context.read<PasswordListViewModel>().numberOfTaggedPasswords[tagViewModel.id]}',
          type: tags,
          onTap: () {
            ViewState viewState = context.read<ViewState>();
            viewState.selectedFolder = '';
            viewState.selectedPassword = '';
            viewState.selectedFavorite = '';
            viewState.sharedByYou = true;
            viewState.selectedSecurity = Security.secure;
            viewState.selectedTag = tagViewModel.id;
            viewState.selectedNode = Nodes.tag;
            viewState.persistViewState();
            context
                .read<PasswordListViewModel>()
                .setPasswordsByTag(context, tagViewModel.id);
          },
        ),
        key: favorite
            ? ValueKey('${tagViewModel.id}favorite')
            : ValueKey(tagViewModel.id),
      ),
    );
  }
  return treeNodes;
}

List<TreeNode> _getShareNodes(BuildContext context) {
  List<TreeNode> treeNodes = [];
  treeNodes.add(
    TreeNode(
      content: _navItem(
        context,
        icon: const Icon(Icons.call_received),
        id: sharedWithYou,
        label: AppLocalizations.of(context)!.sharedWithYou,
        count:
            '${context.read<PasswordListViewModel>().numberOfSharedPasswordsWithYou}',
        type: sharedWithYou,
        onTap: () {
          context
              .read<PasswordListViewModel>()
              .setPasswordsByShare(context, false);
          ViewState viewState = context.read<ViewState>();
          viewState.selectedFolder = '';
          viewState.selectedPassword = '';
          viewState.selectedFavorite = '';
          viewState.sharedByYou = false;
          viewState.selectedSecurity = Security.secure;
          viewState.selectedTag = '';
          viewState.selectedNode = Nodes.shared;
          viewState.persistViewState();
        },
      ),
      key: const ValueKey(sharedWithYou),
    ),
  );
  treeNodes.add(
    TreeNode(
      content: _navItem(
        context,
        icon: const Icon(Icons.call_made),
        id: sharedByYou,
        label: AppLocalizations.of(context)!.sharedByYou,
        count:
            '${context.read<PasswordListViewModel>().numberOfSharedPasswordsByYou}',
        type: sharedByYou,
        onTap: () {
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
          viewState.persistViewState();
        },
      ),
      key: const ValueKey(sharedByYou),
    ),
  );
  return treeNodes;
}

List<TreeNode> _getFavoriteNodes(BuildContext context) {
  List<TreeNode> treeNodes = [];
  List<FolderViewModel> folderViewModels =
      context.read<FolderListViewModel>().getFavoriteFolder();
  List<TagViewModel> tagViewModels =
      context.read<TagListViewModel>().getFavoriteTags();

  treeNodes.add(
    TreeNode(
      content: _navItem(
        context,
        icon: const Icon(Icons.vpn_key_outlined),
        id: favoritePasswords,
        label: AppLocalizations.of(context)!.passwords,
        type: favoritePasswords,
        onTap: () {
          ViewState viewState = context.read<ViewState>();
          viewState.selectedFolder = '';
          viewState.selectedPassword = '';
          viewState.selectedFavorite = '';
          viewState.sharedByYou = true;
          viewState.selectedSecurity = Security.secure;
          viewState.selectedTag = '';
          viewState.selectedNode = Nodes.favorite;
          viewState.persistViewState();
          context.read<PasswordListViewModel>().setFavoritePasswords(context);
        },
      ),
      key: const ValueKey(favoritePasswords),
    ),
  );
  for (FolderViewModel folderViewModel in folderViewModels) {
    treeNodes.addAll(_createFolders({}, folderViewModel.id, context, true));
  }

  treeNodes.addAll(_getTagNodes(context, tagViewModels, true));
  return treeNodes;
}

List<TreeNode> _createFolders(Map<String, List<FolderViewModel>> folderMap,
    String currentFolder, BuildContext context, bool favorite) {
  List<TreeNode> currentLevelNodes = [];
  if (folderMap.containsKey(currentFolder)) {
    for (var folder in folderMap[currentFolder]!) {
      currentLevelNodes.addAll(
        _createFolders(folderMap, folder.id, context, favorite),
      );
    }
  }
  FolderViewModel folderViewModel =
      context.read<FolderListViewModel>().getFolderById(currentFolder);
  if (folderViewModel.id.isEmpty) {
    folderViewModel.id = apiRootFolder;
    folderViewModel.label = AppLocalizations.of(context)!.folder;
  }
  return [
    TreeNode(
      children: currentLevelNodes,
      content: _navItem(
        context,
        icon: const Icon(Icons.folder_outlined),
        id: folderViewModel.id,
        label: context
            .read<ConfigViewModel>()
            .keyChain
            .decrypt(folderViewModel.cseKey, folderViewModel.label),
        count:
            '${context.read<PasswordListViewModel>().numberOfFolderPasswords[folderViewModel.id]}',
        type: folder,
        favIcon: folderViewModel.id != apiRootFolder
            ? FavoriteIcon(folderViewModel)
            : null,
        onTap: () {
          ViewState viewState = context.read<ViewState>();
          viewState.selectedFolder = currentFolder;
          viewState.selectedPassword = '';
          viewState.selectedFavorite = '';
          viewState.sharedByYou = true;
          viewState.selectedSecurity = Security.secure;
          viewState.selectedTag = '';
          viewState.selectedNode = Nodes.folder;
          viewState.persistViewState();
          context
              .read<PasswordListViewModel>()
              .setPasswordsByFolder(context, currentFolder);
        },
      ),
      key: favorite
          ? ValueKey('${folderViewModel.id}favorite')
          : ValueKey(folderViewModel.id),
    )
  ];
}
