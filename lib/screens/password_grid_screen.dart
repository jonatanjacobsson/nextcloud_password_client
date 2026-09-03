// Flutter imports:
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:trina_grid/trina_grid.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/password_grid_header_constants.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/widgets/password_grid/copied_toast.dart';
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

Widget passwordGridScreen(BuildContext context) => const _PasswordGrid();

/// The password table.
///
/// Stateful only so it can remember where the last click landed and keep hold
/// of the grid's state manager: TrinaGrid reports a double tap without a
/// position, and the "Copied!" bubble has to be placed over the cell that was
/// hit.
class _PasswordGrid extends StatefulWidget {
  const _PasswordGrid();

  @override
  State<_PasswordGrid> createState() => _PasswordGridState();
}

class _PasswordGridState extends State<_PasswordGrid> {
  Offset _lastPointerPosition = Offset.zero;

  TrinaGridStateManager? _stateManager;

  @override
  void dispose() {
    CopiedToast.dismiss();

    super.dispose();
  }

  /// The text a cell stands for, or null for the columns that carry no
  /// copyable text: the icon columns and the row menu.
  String? _copyableValue(TrinaCell cell) {
    String raw = cell.value?.toString() ?? '';

    switch (cell.column.field) {
      // the name cell packs favicon and name as "<favicon>~<name>"
      case label:
        int separator = raw.indexOf('~');

        return separator == -1 ? raw : raw.substring(separator + 1);

      case userName:
      case password:
      case url:
        return raw;

      default:
        return null;
    }
  }

  /// Double clicking a cell copies its value - the real password, even while
  /// the password column is obscured - and confirms it above the cell.
  void _copyCell(TrinaGridOnRowDoubleTapEvent event) {
    String? value = _copyableValue(event.cell);

    if (value == null || value.isEmpty) {
      return;
    }

    Clipboard.setData(ClipboardData(text: value));

    CopiedToast.show(
      context,
      AppLocalizations.of(context)!.copiedToClipboard,
      Offset(_lastPointerPosition.dx, _rowTop(event.rowIdx)),
      gap: NcDimens.baseline * 2,
    );
  }

  /// Global y of the top edge of the row at [rowIdx], so the bubble clears the
  /// row instead of landing wherever inside it the pointer happened to be.
  /// Mirrors how TrinaGrid maps a tap back onto a row; the click position is
  /// the fallback while the grid has not been laid out yet.
  double _rowTop(int rowIdx) {
    TrinaGridStateManager? stateManager = _stateManager;

    if (stateManager == null ||
        stateManager.gridGlobalOffset == null ||
        stateManager.scroll.vertical == null) {
      return _lastPointerPosition.dy;
    }

    double top =
        stateManager.bodyTopOffset - stateManager.scroll.verticalOffset;

    for (int index = 0; index < rowIdx; index++) {
      top +=
          stateManager.getRowHeight(index) +
          stateManager.configuration.style.cellHorizontalBorderWidth;
    }

    return top;
  }

  @override
  Widget build(BuildContext context) {
    bool obscurePassword = context.watch<ViewState>().obscurePassword;

    return context.watch<PasswordListViewModel>().passwordViewModels.isEmpty ||
            context.watch<ViewState>().hideData
        ? const PasswordListSkeleton()
        : Listener(
            // the anchor for the "Copied!" bubble; a double tap always follows
            // a pointer down on the very cell that gets copied
            onPointerDown: (PointerDownEvent event) =>
                _lastPointerPosition = event.position,
            child: TrinaGrid(
              onRowChecked: (event) =>
                  context.read<ViewState>().selectedPassword = event.row!.key
                      .toString(),
              onRowDoubleTap: _copyCell,
              onSelected: (TrinaGridOnSelectedEvent event) {
                ValueKey<String> key = event.row!.key as ValueKey<String>;
                context.read<ViewState>().selectedPassword = key.value;
              },

              onLoaded: (TrinaGridOnLoadedEvent event) {
                _stateManager = event.stateManager;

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

                event.stateManager.setSelectingMode(
                  TrinaGridSelectingMode.none,
                );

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
            ),
          );
  }
}
