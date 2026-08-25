// Flutter imports:
// ignore_for_file: library_private_types_in_public_api, use_build_context_synchronously

import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/widgets/single_elements/general_text_input.dart';

Widget serverConnection(BuildContext context) {
  ConnectionCheckButton checkButton = const ConnectionCheckButton();

  return Row(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Expanded(
        child: getGeneralTextInput(TextFieldController.urlTextFieldController,
            onChanged: ((value) {
          context.read<ViewState>().isURLReachable = false;
          checkButton.resetState();
        }), label: AppLocalizations.of(context)!.enterURL, prefix: apiProtocol),
      ),
      Container(
        margin: const EdgeInsets.only(left: NcDimens.baseline * 2),
        child: checkButton,
      ),
    ],
  );
}

class ConnectionCheckButton extends StatefulWidget {
  static bool _loading = false;
  static _ConnectionCheckButtonState state = _ConnectionCheckButtonState();
  const ConnectionCheckButton({super.key});

  @override
  // ignore: no_logic_in_create_state
  _ConnectionCheckButtonState createState() => state;
  void resetState() => state.resetState();
}

class _ConnectionCheckButtonState extends State<ConnectionCheckButton> {
  String _toolTip = '';
  Icon _icon = const Icon(Icons.offline_bolt);

  @override
  Widget build(BuildContext context) {
    _toolTip = AppLocalizations.of(context)!.checkURLReachability;

    NcColors nc = context.ncColors;

    // Nextcloud secondary (primary-light) icon button, standard 34px size.
    return SizedBox(
      width: NcDimens.elementHeight,
      height: NcDimens.elementHeight,
      child: ConnectionCheckButton._loading
          ? OutlinedButton(
              onPressed: null,
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.zero,
                disabledBackgroundColor: nc.primaryLight,
              ),
              child: const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            )
          : Tooltip(
              message: _toolTip,
              child: OutlinedButton(
                onPressed: () async => _checkConnection(),
                style: OutlinedButton.styleFrom(padding: EdgeInsets.zero),
                child: _icon,
              ),
            ),
    );
  }

  void resetState() {
    _toolTip = '';
    _icon = const Icon(Icons.offline_bolt);
    setState(() {});
  }

  Future<void> _checkConnection() async {
    ConnectionCheckButton._loading = true;
    ConfigViewModel configViewModel = context.read<ConfigViewModel>();
    ViewState viewState = context.read<ViewState>();

    setState(() {});

    configViewModel.serverURL = HttpUtils.normalizeServerUrl(
        apiProtocol + TextFieldController.urlTextFieldController.text);

    bool result =
        await viewState.checkURLreachability(configViewModel.serverURL);

    ConnectionCheckButton._loading = false;

    if (result) {
      _toolTip = AppLocalizations.of(context)!.serverReached;
      _icon = Icon(Icons.bolt, color: context.ncColors.success);
    } else {
      _toolTip = AppLocalizations.of(context)!.serverNotReached;
      _icon = Icon(Icons.bolt, color: context.ncColors.error);
    }

    setState(() {});
  }
}
