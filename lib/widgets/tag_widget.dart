// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_styled_toast/flutter_styled_toast.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/widget_constants.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/view_models/tag_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/tag_view_model.dart';

Widget tagWidget(PasswordViewModel password, BuildContext context, String tag) {
  KeyChain keyChain = context.read<ConfigViewModel>().keyChain;

  TagViewModel tagViewModel = context.read<TagListViewModel>().getTagById(tag);

  String label = keyChain.decrypt(tagViewModel.cseKey, tagViewModel.label);

  String color = keyChain.decrypt(tagViewModel.cseKey, tagViewModel.color);

  Color tagColor = Color(int.parse(
    color.replaceFirst(colorHashTag, colorPrefix),
  ));

  // Contrast-checked text color on the tag background.
  Color onTagColor =
      ThemeData.estimateBrightnessForColor(tagColor) == Brightness.dark
          ? Colors.white
          : Colors.black;

  return Container(
    decoration: BoxDecoration(
      color: tagColor,
      borderRadius: BorderRadius.circular(NcDimens.radiusPill),
    ),
    margin: const EdgeInsets.symmetric(horizontal: NcDimens.baseline / 2),
    height: 24,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextButton(
          onPressed: () => showToast('not yet implemented', context: context),
          style: TextButton.styleFrom(
            foregroundColor: onTagColor,
            padding: const EdgeInsets.only(left: 10, right: 4),
            minimumSize: const Size(0, 24),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(NcDimens.radiusPill),
            ),
            textStyle: const TextStyle(
              fontSize: NcDimens.fontSizeSmall,
              fontWeight: FontWeight.w500,
            ),
          ),
          child: Text(label),
        ),
        IconButton(
          alignment: Alignment.center,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(
            minWidth: 24,
            minHeight: 24,
            maxWidth: 24,
            maxHeight: 24,
          ),
          iconSize: 14,
          color: onTagColor,
          onPressed: () => password.deleteTag(context, tagViewModel),
          icon: const Icon(
            Icons.clear,
          ),
        )
      ],
    ),
  );
}
