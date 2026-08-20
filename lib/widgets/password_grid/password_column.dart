import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:trina_grid/trina_grid.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/app_constants.dart';
import 'package:nextcloud_password_client/constants/password_grid_header_constants.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/widgets/dialogs/password_editing_dialog.dart';

/// Deterministic pastel avatar background: derived from the name hash and
/// blended with the theme primary so avatars stay on brand. Text on it is
/// always white.
Color _avatarColor(String name, Color primary) {
  int hash = 0;
  for (int unit in name.codeUnits) {
    hash = 0x1fffffff & (hash * 31 + unit);
  }

  Color base =
      HSLColor.fromAHSL(1, (hash % 360).toDouble(), 0.45, 0.5).toColor();

  return Color.lerp(base, primary, 0.3)!;
}

List<TrinaColumn> getPasswordHeader(
  BuildContext context,
  bool obscurePassword,
) {
  NcColors ncColors = context.ncColors;

  return [
    TrinaColumn(
      title: AppLocalizations.of(context)!.nameColumn,
      field: label,
      type: TrinaColumnType.text(),
      renderer: (rendererContext) {
        List<String> values = rendererContext.cell.value.toString().split('~');
        // Image.memory(const Base64Decoder().convert(values[0])),
        String name = values[1];
        String trimmedName = name.trim();
        String initial = trimmedName.isEmpty
            ? '?'
            : trimmedName.characters.first.toUpperCase();

        Widget avatar = Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: _avatarColor(trimmedName, ncColors.primaryElement),
            shape: BoxShape.circle,
          ),
          child: Text(
            initial,
            style: const TextStyle(
              color: Colors.white,
              fontSize: NcDimens.fontSizeSmall,
              fontWeight: FontWeight.w600,
            ),
          ),
        );

        Widget row = Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            avatar,
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: NcDimens.fontSize,
                  fontWeight: FontWeight.w500,
                  color: ncColors.mainText,
                ),
              ),
            ),
          ],
        );

        ValueKey<String> rowKey = rendererContext.row.key as ValueKey<String>;

        // draggable onto a folder in the navigation tree
        return Draggable<String>(
          data: rowKey.value,
          dragAnchorStrategy: pointerDragAnchorStrategy,
          feedback: Material(
            color: Colors.transparent,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: ncColors.mainBackground,
                borderRadius: BorderRadius.circular(NcDimens.radiusPill),
                border: Border.all(color: ncColors.border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  avatar,
                  const SizedBox(width: 8),
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: NcDimens.fontSize,
                      fontWeight: FontWeight.w500,
                      color: ncColors.mainText,
                    ),
                  ),
                ],
              ),
            ),
          ),
          childWhenDragging: Opacity(opacity: 0.4, child: row),
          child: row,
        );
      },
    ),
    TrinaColumn(
      title: AppLocalizations.of(context)!.usernameColumn,
      field: userName,
      type: TrinaColumnType.text(),
    ),
    TrinaColumn(
      title: AppLocalizations.of(context)!.passwordColumn,
      field: password,
      type: TrinaColumnType.text(),
      enableEditingMode: false,
      formatter: (value) => obscurePassword ? '*****' : value,
    ),
    TrinaColumn(
      title: AppLocalizations.of(context)!.urlColumn,
      field: url,
      type: TrinaColumnType.text(),
    ),
    TrinaColumn(
      title: AppLocalizations.of(context)!.sharedColumn,
      field: shared,
      type: TrinaColumnType.text(),
      renderer: (rendererContext) {
        bool value = rendererContext.cell.value;
        return value
            ? Icon(Icons.check, color: ncColors.success, size: 18)
            : Icon(Icons.highlight_off, color: ncColors.error, size: 18);
      },
    ),
    TrinaColumn(
      title: AppLocalizations.of(context)!.statusColumn,
      field: status,
      type: TrinaColumnType.text(),
      renderer: (rendererContext) {
        switch (rendererContext.cell.value) {
          case securityStatusSecure:
            return Icon(
              MdiIcons.shieldHalfFull,
              color: ncColors.success,
              size: 18,
            );

          case securityStatusWeak:
            return Icon(
              MdiIcons.shieldHalfFull,
              color: ncColors.warning,
              size: 18,
            );

          case securityStatusBreached:
            return Icon(
              MdiIcons.shieldHalfFull,
              color: ncColors.error,
              size: 18,
            );

          default:
            return Icon(
              MdiIcons.shieldHalfFull,
              color: ncColors.textMaxcontrast,
              size: 18,
            );
        }
      },
    ),
    TrinaColumn(
      title: AppLocalizations.of(context)!.passwordMenu,
      field: options,
      type: TrinaColumnType.text(),
      width: 96,
      minWidth: 72,
      frozen: TrinaColumnFrozen.end,
      renderer: (rendererContext) {
        return PopupMenuButton<String>(
          tooltip: AppLocalizations.of(context)!.passwordMenu,
          icon: Icon(
            Icons.more_horiz,
            size: 18,
            color: ncColors.textMaxcontrast,
          ),
          padding: EdgeInsets.zero,
          onSelected: (value) {
            ValueKey<String> rowKey =
                rendererContext.row.key as ValueKey<String>;

            switch (value) {
              case 'edit':
                context.read<ViewState>().selectedPassword = rowKey.value;
                PasswordEditingDialog.showPasswordEditDialog(context);
                break;

              case 'delete':
                context.read<ViewState>().selectedPassword = rowKey.value;
                context.read<PasswordListViewModel>().delete(
                  context,
                  passwordId: context.read<ViewState>().selectedPassword,
                );
                break;

              default:
            }
          },
          itemBuilder: (context) => <PopupMenuEntry<String>>[
            PopupMenuItem<String>(
              value: 'edit',
              child: ListTile(
                leading: const Icon(Icons.edit_outlined, size: 18),
                title: Text(AppLocalizations.of(context)!.editPassword),
              ),
            ),
            PopupMenuItem<String>(
              value: 'delete',
              child: ListTile(
                leading: const Icon(Icons.delete_outline, size: 18),
                title: Text(AppLocalizations.of(context)!.deletePassword),
              ),
            ),
          ],
        );
      },
    ),
  ];
}
