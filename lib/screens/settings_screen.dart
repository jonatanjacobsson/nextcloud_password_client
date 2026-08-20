// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/widgets/nc/nc_header.dart';
import 'package:nextcloud_password_client/widgets/settings/settings.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<StatefulWidget> createState() => SettingsScreenState();
}

class SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    NcColors nc = context.ncColors;

    // Nextcloud 25+ "floating sheet": the settings body is a rounded
    // container framed by the plain theming color of the header.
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
            child: getSettings(context),
          ),
        ),
      ),
    );
  }
}
