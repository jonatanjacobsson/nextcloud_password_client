// Flutter imports:
// ignore_for_file: use_build_context_synchronously

// Flutter imports:

// Dart imports:
import 'dart:io';

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

// Project imports:
import 'package:nextcloud_password_client/screens/window_border.dart';
import 'package:nextcloud_password_client/utils/http_utils.dart';
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';

// Package imports:

// Project imports:

class MissingDependenciesScreen extends StatefulWidget {
  const MissingDependenciesScreen({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _MissingDependenciesScreenState();
}

class _MissingDependenciesScreenState extends State<MissingDependenciesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: getWindowBorder(context, false),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Label(AppLocalizations.of(context)!.initError),
              InkWell(
                child: Label(
                  AppLocalizations.of(context)!.installationInstructionGeneral,
                  style: const TextStyle(color: Colors.blueAccent),
                ),
                onTap: () => HttpUtils().openUrl(
                    'https://gitlab.com/j0chn/nextcloud_password_client/-/wikis/Installation-Guide'),
              ),
              if (Platform.isWindows)
                Label(AppLocalizations.of(context)!
                    .installationInstructionWindows),
              if (Platform.isLinux)
                Label(
                    AppLocalizations.of(context)!.installationInstructionLinux),
              if (Platform.isMacOS)
                Label(
                    AppLocalizations.of(context)!.installationInstructionMacOS),
            ],
          ),
        ],
      ),
    );
  }
}
