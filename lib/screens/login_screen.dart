import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/screens/window_border.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/widgets/client_password.dart';
import 'package:nextcloud_password_client/widgets/continue_button.dart';
import 'package:nextcloud_password_client/widgets/credential_input.dart';
import 'package:nextcloud_password_client/widgets/local_copy.dart';
import 'package:nextcloud_password_client/widgets/server_connection.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(flexibleSpace: getWindowBorder(context, false)),
      bottomNavigationBar: BottomAppBar(
        color: Colors.transparent,
        child: continueButton(context),
        elevation: 0,
      ),
      body: Container(
        alignment: Alignment.center,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(width: 360, child: serverConnection(context)),
            if (context.watch<ViewState>().isURLReachable) ...[
              SizedBox(
                width: 300,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    credentialInput(context),
                    localCopyWidgets(context),
                    clientPassword(context),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
