// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/widgets/formatted_date.dart';

Widget passwordStatisticsDetails(
    BuildContext context, PasswordViewModel password) {
  KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
  NcColors ncColors = context.ncColors;

  FolderViewModel folder =
      context.read<FolderListViewModel>().getFolderById(password.folder);

  String created = formattedDate(password.created.toString());

  String lastEdited = formattedDate(password.edited.toString());

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _sectionHeading(ncColors, AppLocalizations.of(context)!.statistics),
      const SizedBox(height: NcDimens.baseline * 2),
      _detailBlock(ncColors, AppLocalizations.of(context)!.created, created),
      const SizedBox(height: NcDimens.baseline * 3),
      _detailBlock(
          ncColors, AppLocalizations.of(context)!.lastEdited, lastEdited),
      const SizedBox(height: NcDimens.baseline * 3),
      _detailBlock(ncColors, AppLocalizations.of(context)!.id, password.id),
      const SizedBox(height: NcDimens.baseline * 3),
      _detailBlock(ncColors, AppLocalizations.of(context)!.folder,
          keyChain.decrypt(folder.cseKey, folder.label)),
      const SizedBox(height: NcDimens.baseline * 3),
      _detailBlock(ncColors, AppLocalizations.of(context)!.revisionColumn,
          '${password.revisions.length}'),
      const SizedBox(height: NcDimens.baseline * 3),
      _detailBlock(ncColors, AppLocalizations.of(context)!.sharedColumn,
          '${password.shareViewModels.length}'),
    ],
  );
}

Widget _sectionHeading(NcColors ncColors, String text) {
  return Text(
    text,
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(
      fontSize: NcDimens.fontSize,
      fontWeight: FontWeight.w600,
      color: ncColors.mainText,
    ),
  );
}

Widget _detailBlock(NcColors ncColors, String label, String value) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: NcDimens.fontSizeSmall,
          color: ncColors.textMaxcontrast,
        ),
      ),
      const SizedBox(height: NcDimens.baseline / 2),
      Text(
        value,
        softWrap: true,
        style: TextStyle(fontSize: NcDimens.fontSize, color: ncColors.mainText),
      ),
    ],
  );
}
