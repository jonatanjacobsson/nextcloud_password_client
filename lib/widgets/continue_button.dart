// Flutter imports:
// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/api_constants.dart';
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/provider/nextcloud_provider.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/widgets/single_elements/loading_indicator.dart';

Widget continueButton(BuildContext context) {
  ViewState viewState = context.watch<ViewState>();

  return SizedBox(
    height: 44,
    width: double.infinity,
    child: viewState.isLoading
        ? const LoadingIndicator(size: 32)
        : ElevatedButton.icon(
            icon: const Icon(Icons.login),
            onPressed: () => _continue(context),
            label: Text(AppLocalizations.of(context)!.continueText),
          ),
  );
}

void _continue(BuildContext context) async {
  ViewState viewState = context.read<ViewState>();

  // when the server has not been verified yet, do that first instead of
  // presenting a disabled button - a second press performs the actual login
  if (!viewState.isURLReachable) {
    ConfigViewModel configViewModel = context.read<ConfigViewModel>();

    configViewModel.serverURL = HttpUtils.normalizeServerUrl(
        apiProtocol + TextFieldController.urlTextFieldController.text);

    bool reachable =
        await viewState.checkURLreachability(configViewModel.serverURL);

    if (!reachable && context.mounted) {
      showToast(AppLocalizations.of(context)!.serverNotReached,
          duration: const Duration(seconds: 5), context: context);
    }

    return;
  }

  await NextcloudProvider().logIn(context, true);
}
