// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/provider/nextcloud_provider.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';

Widget continueButton(BuildContext context) {
  ViewState viewState = context.watch<ViewState>();

  bool enableContinueButton =
      viewState.isURLReachable;

  return viewState.isLoading
      ? const CircularProgressIndicator()
      : TextButton(
          style: ButtonStyle(
            foregroundColor: enableContinueButton
                ? WidgetStateProperty.all(Colors.white)
                : WidgetStateProperty.all(Colors.black),
            backgroundColor: enableContinueButton
                ? WidgetStateProperty.all(Colors.blue)
                : WidgetStateProperty.all(Colors.grey),
          ),
          onPressed: enableContinueButton ? () => _continue(context) : null,
          child: Text(AppLocalizations.of(context)!.continueText),
        );
}

void _continue(BuildContext context) async {
  await NextcloudProvider.logIn(context, true);
}
