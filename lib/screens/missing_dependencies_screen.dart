// Dart imports:
import 'dart:io';

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:locale_switcher/locale_switcher.dart';

// Project imports:
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';
import 'package:nextcloud_password_client/widgets/nc/nc_header.dart';

class MissingDependenciesScreen extends StatefulWidget {
  const MissingDependenciesScreen({super.key});

  @override
  State<StatefulWidget> createState() => _MissingDependenciesScreenState();
}

class _MissingDependenciesScreenState extends State<MissingDependenciesScreen> {
  @override
  Widget build(BuildContext context) {
    NcColors nc = context.ncColors;

    return Scaffold(
      appBar: getNcHeader(context, false),
      body: Container(
        color: nc.backgroundPlain,
        padding: const EdgeInsets.fromLTRB(
          NcDimens.bodyContainerMargin,
          0,
          NcDimens.bodyContainerMargin,
          NcDimens.bodyContainerMargin,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(NcDimens.radiusContainerLarge),
          child: Container(
            color: nc.mainBackground,
            width: double.infinity,
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(NcDimens.baseline * 4),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),

                  // Nextcloud empty state: dimmed 64px icon, 20px semi-bold
                  // title and max-contrast description below.
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64,
                        color: nc.mainText.withValues(alpha: 0.4),
                      ),

                      const SizedBox(height: NcDimens.baseline * 4),

                      Text(
                        AppLocalizations.of(context)!.initError,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: nc.mainText,
                        ),
                      ),

                      const SizedBox(height: NcDimens.baseline * 2),

                      InkWell(
                        borderRadius:
                            BorderRadius.circular(NcDimens.radiusSmall),
                        onTap: () => HttpUtils().openUrl(
                            'https://gitlab.com/j0chn/nextcloud_password_client/-/wikis/Installation-Guide'),
                        child: Padding(
                          padding: const EdgeInsets.all(NcDimens.baseline),
                          child: Text(
                            AppLocalizations.of(context)!
                                .installationInstructionGeneral,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: nc.primaryElement,
                              decoration: TextDecoration.underline,
                              decorationColor: nc.primaryElement,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: NcDimens.baseline * 2),

                      if (Platform.isWindows)
                        Text(
                          AppLocalizations.of(context)!
                              .installationInstructionWindows,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: nc.textMaxcontrast),
                        ),

                      if (Platform.isLinux)
                        Text(
                          AppLocalizations.of(context)!
                              .installationInstructionLinux,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: nc.textMaxcontrast),
                        ),

                      if (Platform.isMacOS)
                        Text(
                          AppLocalizations.of(context)!
                              .installationInstructionMacOS,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: nc.textMaxcontrast),
                        ),

                      const SizedBox(height: NcDimens.baseline * 6),

                      LocaleSwitcher.menu(
                        title:
                            AppLocalizations.of(context)!.languageSelection,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
