import 'package:flutter/cupertino.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/folder_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/widgets/formatted_date.dart';
import 'package:provider/provider.dart';

Widget passwordStatisticsDetails(
    BuildContext context, PasswordViewModel password) {
  KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
  FolderViewModel folder =
      context.read<FolderListViewModel>().getFolderById(password.folder);
  String created = formattedDate(
      keyChain.decrypt(password.cseKey, password.created.toString()));
  String lastEdited = formattedDate(
      keyChain.decrypt(password.cseKey, password.edited.toString()));
  return Column(
    children: [
      const Text('statistics'),
      Column(
        children: [
          Row(
            children: [
              const Text('created'),
              Text(created),
            ],
          ),
          Row(
            children: [
              const Text('last edited'),
              Text(lastEdited),
            ],
          ),
          Row(
            children: [
              const Text('id'),
              Text(password.id),
            ],
          ),
          Row(
            children: [
              const Text('folder'),
              Text(keyChain.decrypt(folder.cseKey, folder.label)),
            ],
          ),
          Row(
            children: [
              const Text('revisions'),
              Text(password.revisions.length.toString() + ' revisions'),
            ],
          ),
          Row(
            children: [
              const Text('shares'),
              Text(password.shareViewModels.length.toString() + ' shares'),
            ],
          ),
        ],
      ),
    ],
  );
}
