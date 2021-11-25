import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/widgets/password_tags.dart';

import 'favorite_button.dart';

Widget generalPasswordInformationRow(PasswordViewModel password) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      Column(children: [FavoriteIcon(password)]),
      passwordTags(password),
    ],
  );
}
