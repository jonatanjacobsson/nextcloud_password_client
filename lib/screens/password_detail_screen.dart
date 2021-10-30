import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';
import 'package:nextcloud_password_client/widgets/single_elements/password_input.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

Widget passwordDetailScreen(BuildContext context) {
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
      child: Row(
        children: [
          Row(
            children: [
              Column(
                children: const [
                  Label('User'),
                  SizedBox(width: 10, height: 30),
                  Label('Passwords'),
                  SizedBox(width: 10, height: 30),
                  Label('Notizen'),
                ],
              ),
              const SizedBox(width: 30, height: 10),
              Column(
                children: [
                  Label(configViewModel.keyChain
                      .decrypt(password.cseKey, password.username)),
                  const SizedBox(width: 10, height: 30),
                  PasswordText(passwordController, '', null),
                  const SizedBox(width: 10, height: 30),
                  SingleChildScrollView(
                    child: Label(configViewModel.keyChain
                        .decrypt(password.cseKey, password.notes)),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(width: 150),
          Row(
            children: [
              Column(
                children: const [
                  Label('Url'),
                  SizedBox(width: 10, height: 30),
                  Label('Status'),
                ],
              ),
              const SizedBox(width: 30, height: 10),
              Column(
                children: [
                  InkWell(
                      child: Text(
                        configViewModel.keyChain
                            .decrypt(password.cseKey, password.url),
                        style: const TextStyle(color: Colors.blueAccent),
                      ),
                      onTap: () => launch(configViewModel.keyChain
                          .decrypt(password.cseKey, password.url))),
                  const SizedBox(width: 10, height: 30),
                  Label(password.status.toString()),
                ],
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
