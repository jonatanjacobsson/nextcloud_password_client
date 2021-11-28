import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/widgets/tag_widget.dart';
import 'package:provider/provider.dart';

import 'favorite_button.dart';

Widget generalPasswordInformationRow(
    BuildContext context, PasswordViewModel password) {
  KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
  int timestamp =
      int.parse(keyChain.decrypt(password.cseKey, password.updated.toString()));
  var date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
  String formattedDate = DateFormat('yyyy-MM-dd – kk:mm').format(date);
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      FavoriteIcon(password),
      Text(formattedDate),
      const SizedBox(width: 5),
      for (String tag in password.tags) tagWidget(context, tag)
    ],
  );
}
