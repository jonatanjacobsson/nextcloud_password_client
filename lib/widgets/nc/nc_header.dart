// Flutter imports:
import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/menu_constants.dart';
import 'package:nextcloud_password_client/constants/widget_constants.dart';
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/widgets/menu/selection_handler.dart';

/// The Nextcloud style header bar, shown below the native window title bar.
///
/// Carries the app branding, the global password search and the overflow
/// menu - window controls and dragging are handled by the OS.
PreferredSize getNcHeader(BuildContext context, bool mainScreen) {
  NcColors nc = context.ncColors;

  return PreferredSize(
    preferredSize: const Size.fromHeight(NcDimens.headerHeight),
    child: Container(
      color: nc.backgroundPlain,
      child: Row(
        children: [
          const SizedBox(width: 14),
          Flexible(child: _branding(context)),
          const Spacer(),
          if (mainScreen) Flexible(flex: 3, child: _searchField(context)),
          const Spacer(),
          if (mainScreen) _overflowMenu(context),
          const SizedBox(width: 8),
        ],
      ),
    ),
  );
}

Widget _branding(BuildContext context) {
  NcColors nc = context.ncColors;

  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(MdiIcons.keyChain, color: nc.backgroundPlainText, size: 24),
      const SizedBox(width: 10),
      Flexible(
        child: Text(
          appTitle,
          maxLines: 1,
          softWrap: false,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: nc.backgroundPlainText,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ],
  );
}

Widget _searchField(BuildContext context) {
  NcColors nc = context.ncColors;

  return ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 420, maxHeight: 34),
    child: TextField(
      controller: TextFieldController.searchController,
      onChanged: (value) {
        // the grid is not mounted while the initial data is loading
        if (context.read<PasswordListViewModel>().passwordViewModels.isEmpty) {
          return;
        }
        context.read<PasswordListViewModel>().searchPasswords(context, value);
      },
      style: TextStyle(color: nc.backgroundPlainText, fontSize: 14),
      cursorColor: nc.backgroundPlainText,
      decoration: InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 7),
        prefixIcon: Icon(Icons.search,
            color: nc.backgroundPlainText.withValues(alpha: 0.8), size: 18),
        hintText: AppLocalizations.of(context)!.searchPassword,
        hintStyle: TextStyle(
            color: nc.backgroundPlainText.withValues(alpha: 0.8),
            fontSize: 14),
        filled: true,
        fillColor: nc.backgroundPlainText.withValues(alpha: 0.15),
        // the global hoverColor is near-white and would wash out the
        // white search text on the colored header
        hoverColor: nc.backgroundPlainText.withValues(alpha: 0.07),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(NcDimens.radiusPill),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(NcDimens.radiusPill),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(NcDimens.radiusPill),
          borderSide: BorderSide(
              color: nc.backgroundPlainText.withValues(alpha: 0.6), width: 2),
        ),
      ),
    ),
  );
}

Widget _overflowMenu(BuildContext context) {
  NcColors nc = context.ncColors;

  return PopupMenuButton<String>(
    tooltip: AppLocalizations.of(context)!.settingsMenuItem,
    icon: Icon(Icons.more_vert, color: nc.backgroundPlainText),
    offset: const Offset(0, NcDimens.headerHeight - 4),
    onSelected: (value) => handleMenuItemSelection(context, value),
    itemBuilder: (context) => <PopupMenuEntry<String>>[
      PopupMenuItem<String>(
        value: settings,
        child: ListTile(
          leading: const Icon(Icons.settings_outlined),
          title: Text(AppLocalizations.of(context)!.settingsMenuItem),
        ),
      ),
      const PopupMenuDivider(),
      PopupMenuItem<String>(
        value: onlineHelp,
        child: ListTile(
          leading: const Icon(Icons.help_outline),
          title: Text(AppLocalizations.of(context)!.onlineHelpMenuItem),
        ),
      ),
      PopupMenuItem<String>(
        value: donate,
        child: ListTile(
          leading: const Icon(Icons.favorite_outline),
          title: Text(AppLocalizations.of(context)!.donationMenuItem),
        ),
      ),
      PopupMenuItem<String>(
        value: reportBug,
        child: ListTile(
          leading: const Icon(Icons.bug_report_outlined),
          title: Text(AppLocalizations.of(context)!.reportIssueMenuItem),
        ),
      ),
      PopupMenuItem<String>(
        value: about,
        child: ListTile(
          leading: const Icon(Icons.info_outline),
          title: Text(AppLocalizations.of(context)!.aboutMenuItem),
        ),
      ),
    ],
  );
}
