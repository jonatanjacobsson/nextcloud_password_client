import 'package:flutter/cupertino.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/views/widgets/single_elements/label.dart';
import 'package:nextcloud_password_client/views/widgets/single_elements/password_input.dart';
import 'package:provider/provider.dart';

Widget clientPassword(BuildContext context) {
  return context.watch<ViewState>().isURLReachable
      ? Column(
          children: [
            _clientPasswordLabel(context),
            _clientPasswordInput(context),
          ],
        )
      : const SizedBox.shrink();
}

Widget _clientPasswordInput(BuildContext context) {
  return PasswordText(
      TextFieldController.clientPasswordFieldController, '', null);
}

Widget _clientPasswordLabel(BuildContext context) {
  return Label(AppLocalizations.of(context)!.clientPassword);
}
