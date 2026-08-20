import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:trina_grid/trina_grid.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/app_constants.dart';
import 'package:nextcloud_password_client/constants/password_grid_header_constants.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';

List<TrinaColumn> getPasswordHeader(
  BuildContext context,
  bool obscurePassword,
) {
  return [
    TrinaColumn(
      title: AppLocalizations.of(context)!.nameColumn,
      field: label,
      type: TrinaColumnType.text(),
      renderer: (rendererContext) {
        List<String> values = rendererContext.cell.value.toString().split('~');

        return Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            // Image.memory(const Base64Decoder().convert(values[0])),
            // const SizedBox(width: 10),
            Expanded(
              child: Text(
                values[1],
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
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
            ? const Icon(Icons.check, color: Colors.green)
            : const Icon(Icons.highlight_off, color: Colors.red);
      },
    ),
    TrinaColumn(
      title: AppLocalizations.of(context)!.statusColumn,
      field: status,
      type: TrinaColumnType.text(),
      renderer: (rendererContext) {
        switch (rendererContext.cell.value) {
          case securityStatusSecure:
            return Icon(MdiIcons.shieldHalfFull, color: Colors.green);

          case securityStatusWeak:
            return Icon(MdiIcons.shieldHalfFull, color: Colors.amber);

          case securityStatusBreached:
            return Icon(MdiIcons.shieldHalfFull, color: Colors.red);

          default:
            return Icon(MdiIcons.shieldHalfFull);
        }
      },
    ),
    TrinaColumn(
      title: AppLocalizations.of(context)!.passwordMenu,
      field: options,
      type: TrinaColumnType.text(),
      renderer: (rendererContext) {
        return PopupMenuButton<String>(
          onSelected: (value) {
            switch (value) {
              case 'delete':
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
              value: 'delete',
              child: ListTile(
                title: Text(AppLocalizations.of(context)!.deletePassword),
              ),
            ),
          ],
        );
      },
    ),
  ];
}
