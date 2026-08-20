// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:trina_grid/trina_grid.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/widgets/password_grid/password_column.dart';
import 'package:nextcloud_password_client/widgets/password_grid/password_row.dart';
import 'package:nextcloud_password_client/widgets/single_elements/skeleton_loader.dart';

/// Nextcloud content-list styling for the TrinaGrid: borderless rows,
/// main-background surface, hover + primary-light selection tints.
TrinaGridConfiguration _ncGridConfiguration(NcColors ncColors) {
  return TrinaGridConfiguration(
    style: TrinaGridStyleConfig(
      enableGridBorderShadow: false,
      enableColumnBorderVertical: false,
      enableColumnBorderHorizontal: false,
      enableCellBorderVertical: false,
      enableCellBorderHorizontal: false,
      enableRowHoverColor: true,
      gridBackgroundColor: ncColors.mainBackground,
      rowColor: ncColors.mainBackground,
      rowHoveredColor: ncColors.backgroundHover,
      // selected row: a clear primary tint plus a primary outline on the
      // current cell so it is obvious what Ctrl+C / Ctrl+B will copy
      activatedColor: ncColors.primaryLightHover,
      activatedBorderColor: ncColors.primaryElement,
      inactivatedBorderColor: Colors.transparent,
      rowCheckedColor: ncColors.primaryLight,
      cellColorInEditState: ncColors.mainBackground,
      cellColorInReadOnlyState: ncColors.mainBackground,
      gridBorderColor: ncColors.border,
      gridBorderWidth: 1,
      cellVerticalBorderWidth: 0,
      cellHorizontalBorderWidth: 0,
      borderColor: ncColors.border,
      iconColor: ncColors.textMaxcontrast,
      disabledIconColor: ncColors.textMaxcontrast.withValues(alpha: 0.5),
      menuBackgroundColor: ncColors.mainBackground,
      iconSize: 18,
      rowHeight: 46,
      columnHeight: 44,
      columnTextStyle: TextStyle(
        fontSize: NcDimens.fontSizeSmall,
        fontWeight: FontWeight.w600,
        color: ncColors.textMaxcontrast,
      ),
      cellTextStyle: TextStyle(
        fontSize: NcDimens.fontSize,
        color: ncColors.mainText,
      ),
    ),
  );
}

Widget passwordGridScreen(BuildContext context) {
  bool obscurePassword = context.watch<ViewState>().obscurePassword;

  return context.watch<PasswordListViewModel>().passwordViewModels.isEmpty ||
          context.watch<ViewState>().hideData
      ? const PasswordListSkeleton()
      : TrinaGrid(
          onRowChecked: (event) => context.read<ViewState>().selectedPassword =
              event.row!.key.toString(),
          onSelected: (TrinaGridOnSelectedEvent event) {
            ValueKey<String> key = event.row!.key as ValueKey<String>;
            context.read<ViewState>().selectedPassword = key.value;
          },

          onLoaded: (TrinaGridOnLoadedEvent event) {
            ViewState viewState = context.read<ViewState>();
            //Nodes lastSelectedNode = viewState.selectedNode;
            if (viewState.sortedColumn.isNotEmpty) {
              TrinaColumn? sortColumn;

              for (TrinaColumn column in event.stateManager.columns) {
                if (column.title == viewState.sortedColumn) {
                  sortColumn = column;
                }
              }

              if (sortColumn != null) {
                switch (viewState.columnSort) {
                  case 'none':
                  case '':
                    break;

                  case 'ascending':
                    event.stateManager.sortAscending(sortColumn);

                    break;

                  case 'descending':
                    event.stateManager.sortDescending(sortColumn);

                    break;
                }
              }
            }

            event.stateManager.setSelectingMode(TrinaGridSelectingMode.none);

            PasswordListViewModel passwordListViewModel = context
                .read<PasswordListViewModel>();

            passwordListViewModel.trinaStateManager = event.stateManager;

            passwordListViewModel.setPasswordsInitially(context);

            TrinaRow? trinaRow = passwordListViewModel.getRowByPassword(
              context.read<ViewState>().selectedPassword,
            );

            if (trinaRow != null) {
              event.stateManager.setCurrentCell(
                trinaRow.cells.values.first,
                trinaRow.state.index,
              );
            }

            event.stateManager.addListener(() {
              /*
              TODO: change logic so passwords are returned and the grid is reseted here not in passwordlistviewmodel.
              if (lastSelectedNode != context.read<ViewState>().selectedNode) {
                event.stateManager.appendRows(passwordListViewModel.get);
              }*/
              if (event.stateManager.getSortedColumn != null) {
                viewState.sortedColumn =
                    event.stateManager.getSortedColumn!.title;

                switch (event.stateManager.getSortedColumn?.sort) {
                  case TrinaColumnSort.none:
                  case null:
                    viewState.columnSort = 'none';

                    break;

                  case TrinaColumnSort.ascending:
                    viewState.columnSort = 'ascending';

                    break;

                  case TrinaColumnSort.descending:
                    viewState.columnSort = 'descending';

                    break;
                }
              }
            });
          },

          columns: getPasswordHeader(context, obscurePassword),
          rows: getPasswordRows(context),
          mode: TrinaGridMode.select,
          configuration: _ncGridConfiguration(context.ncColors),
        );
}
