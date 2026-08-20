// Flutter imports:
import 'package:flutter/material.dart';
import 'package:locale_switcher/locale_switcher.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/widget_constants.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/widgets/client_password.dart';
import 'package:nextcloud_password_client/widgets/continue_button.dart';
import 'package:nextcloud_password_client/widgets/nc/nc_header.dart';
import 'package:nextcloud_password_client/widgets/saving_input.dart';
import 'package:nextcloud_password_client/widgets/server_connection.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    NcColors nc = context.ncColors;

    return Scaffold(
      appBar: getNcHeader(context, false),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              nc.backgroundPlain,
              Color.lerp(nc.backgroundPlain, const Color(0xFF00325C), 0.55)!,
            ],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(MdiIcons.keyChain, size: 64, color: nc.backgroundPlainText),
                const SizedBox(height: 12),
                Text(
                  appTitle,
                  style: TextStyle(
                    color: nc.backgroundPlainText,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 28),
                Container(
                  width: 380,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: nc.mainBackground,
                    borderRadius:
                        BorderRadius.circular(NcDimens.radiusContainer),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.25),
                        blurRadius: 25,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.enterURL,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      serverConnection(context),
                      if (context.watch<ViewState>().isURLReachable) ...[
                        const SizedBox(height: 8),
                        savingInput(context),
                        clientPassword(context),
                      ],
                      const SizedBox(height: 20),
                      continueButton(context),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: nc.mainBackground.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(NcDimens.radiusPill),
                  ),
                  child: LocaleSwitcher.menu(
                    title: AppLocalizations.of(context)!.languageSelection,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
