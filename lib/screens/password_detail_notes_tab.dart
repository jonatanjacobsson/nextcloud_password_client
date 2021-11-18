import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:provider/provider.dart';

Widget getPasswordNotesTab(BuildContext context) {
  ConfigViewModel configViewModel = context.read<ConfigViewModel>();
  PasswordViewModel password = context
      .read<PasswordListViewModel>()
      .getPasswordById(context.watch<ViewState>().selectedPassword);
  TextEditingController passwordController =
      TextFieldController.passwordController;
  passwordController.text =
      configViewModel.keyChain.decrypt(password.cseKey, password.password);
  final ScrollController _detailScrollController = ScrollController();
  final ScrollController _detailScrollController2 = ScrollController();
  return SingleChildScrollView(
    controller: _detailScrollController,
    scrollDirection: Axis.vertical,
    child: SingleChildScrollView(
      controller: _detailScrollController2,
      scrollDirection: Axis.horizontal,
      child: SingleChildScrollView(
        child: MarkdownBody(
            onTapLink: (text, href, title) => HttpUtils.openUrl(context, href!),
            data: configViewModel.keyChain
                .decrypt(password.cseKey, password.notes)),
      ),
    ),
  );
}
