import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:nextcloud_password_client/constants/password_grid_header_constants.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:provider/provider.dart';

List<PlutoColumn> getPasswordHeader(BuildContext context) {
  return [
    PlutoColumn(
      title: AppLocalizations.of(context)!.labelColumn,
      field: label,
      type: PlutoColumnType.text(),
    ),
    PlutoColumn(
      title: AppLocalizations.of(context)!.usernameColumn,
      field: userName,
      type: PlutoColumnType.text(),
    ),
    PlutoColumn(
      title: AppLocalizations.of(context)!.passwordColumn,
      field: password,
      type: PlutoColumnType.text(),
      enableEditingMode: false,
      formatter: (value) =>
          context.watch<ViewState>().obscurePassword ? '*****' : value,
    ),
    PlutoColumn(
      title: AppLocalizations.of(context)!.urlColumn,
      field: url,
      type: PlutoColumnType.text(),
    ),
    PlutoColumn(
      title: AppLocalizations.of(context)!.sharedColumn,
      field: shared,
      type: PlutoColumnType.text(),
    ),
    PlutoColumn(
      title: AppLocalizations.of(context)!.statusColumn,
      field: status,
      type: PlutoColumnType.text(),
      //renderer: (rendererContext) {
      //  return const Icon(Icons.accessibility_outlined);
      //}),
    )
  ];
}
