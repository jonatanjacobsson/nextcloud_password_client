// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:nextcloud_password_client/l10n/app_localizations.dart';

// Project imports:
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';

Widget passwordSecurityDetails(
    BuildContext context, PasswordViewModel password) {
  NcColors ncColors = context.ncColors;

  late String statusLabel;
  late Color statusColor;

  late String sseText;

  switch (password.statusCode) {
    case 'BREACHED':
      statusLabel = AppLocalizations.of(context)!.breached;
      statusColor = ncColors.error;
      break;

    case 'OUTDATED':
      statusLabel = AppLocalizations.of(context)!.expired;
      statusColor = ncColors.warning;
      break;

    case 'DUPLICATE':
      statusLabel = AppLocalizations.of(context)!.duplicate;
      statusColor = ncColors.warning;
      break;

    case 'GOOD':
    default:
      statusLabel = AppLocalizations.of(context)!.secure;
      statusColor = ncColors.success;
      break;
  }

  switch (password.sseType) {
    case 'SSEv1r1':
      sseText = AppLocalizations.of(context)!.sse1r1;
      break;

    case 'SSEv1r2':
      sseText = AppLocalizations.of(context)!.ssev1r2;
      break;

    case 'SSEv2':
      sseText = AppLocalizations.of(context)!.ssev2;
      break;

    case 'none':
    default:
      sseText = AppLocalizations.of(context)!.noEncryption;
      break;
  }

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _sectionHeading(ncColors, AppLocalizations.of(context)!.security),
      const SizedBox(height: NcDimens.baseline * 2),
      _detailBlock(
        ncColors,
        AppLocalizations.of(context)!.statusColumn,
        Row(
          children: [
            Icon(MdiIcons.shieldHalfFull, size: 20, color: statusColor),
            const SizedBox(width: NcDimens.baseline),
            Expanded(
              child: Text(
                statusLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style:
                    TextStyle(fontSize: NcDimens.fontSize, color: statusColor),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: NcDimens.baseline * 3),
      _detailBlock(
        ncColors,
        AppLocalizations.of(context)!.serverEncryption,
        _valueText(ncColors, sseText),
      ),
      const SizedBox(height: NcDimens.baseline * 3),
      _detailBlock(
        ncColors,
        AppLocalizations.of(context)!.clientEncryption,
        _valueText(
            ncColors,
            password.cseType == 'none'
                ? AppLocalizations.of(context)!.noEncryption
                : 'libsodium'),
      ),
      const SizedBox(height: NcDimens.baseline * 3),
      _detailBlock(
        ncColors,
        'sha1',
        Text(
          password.hash,
          softWrap: true,
          style: TextStyle(
            fontSize: NcDimens.fontSizeSmall,
            color: ncColors.mainText,
          ),
        ),
      ),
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

Widget _detailBlock(NcColors ncColors, String label, Widget value) {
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
      value,
    ],
  );
}

Widget _valueText(NcColors ncColors, String text) {
  return Text(
    text,
    maxLines: 2,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(fontSize: NcDimens.fontSize, color: ncColors.mainText),
  );
}
