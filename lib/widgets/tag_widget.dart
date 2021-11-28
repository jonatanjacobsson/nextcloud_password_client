import 'package:flutter/cupertino.dart';
import 'package:nextcloud_password_client/constants/widget_constants.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/tag_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/tag_view_model.dart';
import 'package:provider/provider.dart';

Widget tagWidget(BuildContext context, String tag) {
  KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
  TagViewModel tagViewModel = context.read<TagListViewModel>().getTagById(tag);
  String label = keyChain.decrypt(tagViewModel.cseKey, tagViewModel.label);
  String color = keyChain.decrypt(tagViewModel.cseKey, tagViewModel.color);
  return Row(
    children: [
      const SizedBox(width: 5),
      Text(
        label,
        style: TextStyle(
          backgroundColor: Color(
            int.parse(
              color.replaceFirst(colorHashTag, colorPrefix),
            ),
          ),
        ),
      )
    ],
  );
}
