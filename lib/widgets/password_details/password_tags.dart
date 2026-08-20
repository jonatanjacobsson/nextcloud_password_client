// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/view_models/tag_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/tag_view_model.dart';

Widget passwordTags(PasswordViewModel password) {
  return Builder(
    builder: (BuildContext context) {
      KeyChain keyChain = context.read<ConfigViewModel>().keyChain;

      return Wrap(
        spacing: NcDimens.baseline,
        runSpacing: NcDimens.baseline,
        children: [
          for (String tag in password.tags)
            _tagChip(context, keyChain, tag),
        ],
      );
    },
  );
}

Widget _tagChip(BuildContext context, KeyChain keyChain, String tag) {
  TagViewModel tagViewModel =
      context.read<TagListViewModel>().getTagById(tag);

  String label = keyChain.decrypt(tagViewModel.cseKey, tagViewModel.label);

  Color tagColor = Color(
    int.parse(
      tagViewModel.color.replaceFirst('#', '0xff'),
    ),
  );

  Color textColor =
      ThemeData.estimateBrightnessForColor(tagColor) == Brightness.dark
          ? Colors.white
          : Colors.black;

  return Container(
    padding: const EdgeInsets.symmetric(
      horizontal: NcDimens.baseline * 2,
      vertical: NcDimens.baseline / 2,
    ),
    decoration: BoxDecoration(
      color: tagColor,
      borderRadius: BorderRadius.circular(NcDimens.radiusPill),
    ),
    child: Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: NcDimens.fontSizeSmall,
        color: textColor,
      ),
    ),
  );
}
