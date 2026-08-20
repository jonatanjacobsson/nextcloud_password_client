// Dart imports:
import 'dart:convert';

// Flutter imports:
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/view_models/server_config_view_model.dart';
import 'package:nextcloud_password_client/widgets/single_elements/password_input.dart';

Widget generalPasswordDetails(
    BuildContext context, PasswordViewModel password) {
  ConfigViewModel configViewModel = context.read<ConfigViewModel>();
  NcColors ncColors = context.ncColors;

  TextEditingController passwordController =
      TextFieldController.passwordController;

  passwordController.text =
      configViewModel.keyChain.decrypt(password.cseKey, password.password);

  String username =
      configViewModel.keyChain.decrypt(password.cseKey, password.username);
  String url = configViewModel.keyChain.decrypt(password.cseKey, password.url);

  List<Widget> customFields = _getCustomFields(
      password,
      configViewModel.keyChain,
      context.read<ServerConfigViewModel>().serverBaseUrlWebdav,
      ncColors);

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _sectionHeading(ncColors, AppLocalizations.of(context)!.general),
      const SizedBox(height: NcDimens.baseline * 2),
      _detailBlock(
        ncColors,
        AppLocalizations.of(context)!.usernameColumn,
        Row(
          children: [
            Expanded(
              child: Text(
                username,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: NcDimens.fontSize,
                  color: ncColors.mainText,
                ),
              ),
            ),
            _copyButton(
              () => Clipboard.setData(ClipboardData(text: username)),
            ),
          ],
        ),
      ),
      const SizedBox(height: NcDimens.baseline * 3),
      _detailBlock(
        ncColors,
        AppLocalizations.of(context)!.passwordColumn,
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: PasswordText(passwordController)),
            _copyButton(
              () => Clipboard.setData(
                ClipboardData(
                  text: configViewModel.keyChain
                      .decrypt(password.cseKey, password.password),
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: NcDimens.baseline * 3),
      _detailBlock(
        ncColors,
        AppLocalizations.of(context)!.urlColumn,
        InkWell(
          onTap: () => HttpUtils().openUrl(url),
          child: Text(
            url,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: NcDimens.fontSize,
              color: ncColors.primaryElement,
            ),
          ),
        ),
      ),
      for (Widget customField in customFields) ...[
        const SizedBox(height: NcDimens.baseline * 3),
        customField,
      ],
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

Widget _copyButton(VoidCallback onPressed) {
  return IconButton(
    onPressed: onPressed,
    icon: const Icon(Icons.copy_outlined),
    iconSize: 16,
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints.tightFor(width: 24, height: 24),
  );
}

List<Widget> _getCustomFields(PasswordViewModel password, KeyChain keyChain,
    String webdavUrl, NcColors ncColors) {
  List<Widget> customFields = [];

  TextStyle valueStyle =
      TextStyle(fontSize: NcDimens.fontSize, color: ncColors.mainText);
  TextStyle linkStyle =
      TextStyle(fontSize: NcDimens.fontSize, color: ncColors.primaryElement);

  if (password.customFields.isNotEmpty) {
    List<dynamic> customFieldList =
        jsonDecode(keyChain.decrypt(password.cseKey, password.customFields));
    for (dynamic field in customFieldList) {
      String label = field['label'];
      String value = field['value'];
      switch (field['type']) {
        case 'secret':
          /*TextEditingController secretController = TextEditingController();
        customFields.add(Row(children: [
          Text(label),
          PasswordText(secretController, value, '')
        ]));*/
          break;
        case 'email':
          customFields.add(
            _detailBlock(
              ncColors,
              label,
              InkWell(
                onTap: () => HttpUtils().openUrl('mailto:$value'),
                child: Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: linkStyle,
                ),
              ),
            ),
          );
          break;
        case 'url':
          customFields.add(
            _detailBlock(
              ncColors,
              label,
              InkWell(
                onTap: () => HttpUtils().openUrl(value),
                child: Text(
                  field['value'],
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: linkStyle,
                ),
              ),
            ),
          );
          break;
        case 'file':
          customFields.add(
            _detailBlock(
              ncColors,
              label,
              InkWell(
                onTap: () => HttpUtils().openUrl(webdavUrl + value),
                child: Text(
                  field['value'],
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: linkStyle,
                ),
              ),
            ),
          );
          break;
        case 'data':
          break;
        case 'text':
        default:
          customFields.add(
            _detailBlock(
              ncColors,
              label,
              Text(value, style: valueStyle),
            ),
          );
          break;
      }
    }
  }
  return customFields;
}
