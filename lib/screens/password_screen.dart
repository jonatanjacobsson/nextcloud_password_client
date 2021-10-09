import 'package:flutter/material.dart';
import 'package:multi_split_view/multi_split_view.dart';
import 'package:nextcloud_password_client/screens/password_detail_screen.dart';
import 'package:nextcloud_password_client/screens/password_folder_screen.dart';
import 'package:nextcloud_password_client/screens/password_list_screen.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/views/widgets/client_password_alert.dart';
import 'package:provider/src/provider.dart';

class PasswordScreen extends StatefulWidget {
  const PasswordScreen({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen> {
  MultiSplitViewController folderSplitController =
      MultiSplitViewController(weights: [0.3]);

  MultiSplitViewController passwordSplitController =
      MultiSplitViewController(weights: [0.7]);

  @override
  Widget build(BuildContext context) {
    bool authenticatedClient = context.read<ViewState>().clientAuthenticated;

    MultiSplitView passwordSplit = MultiSplitView(
      minimalWeight: 0.5,
      minimalSize: 150,
      axis: Axis.vertical,
      controller: passwordSplitController,
      children: [
        Center(
          child: passwordListScreen(context),
        ),
        Center(
          child: passwordDetailScreen(context),
        ),
      ],
    );

    MultiSplitView folderSplit = MultiSplitView(
        controller: folderSplitController,
        minimalWeight: 0.2,
        minimalSize: 80,
        children: [
          Center(
            child: passwordFolderScreen(context),
          ),
          passwordSplit
        ]);

    MultiSplitViewTheme theme = MultiSplitViewTheme(
        child: folderSplit,
        data: MultiSplitViewThemeData(
            dividerThickness: 1, dividerColor: Colors.white));

    if (context.read<CredentialsViewModel>().clientPassword.isNotEmpty) {
      if (!authenticatedClient) {
        _showClientPasswordDialog(context);
        return const SizedBox.shrink();
      } else {
        return Scaffold(body: theme);
      }
    } else {
      return Scaffold(body: theme);
    }
  }
}

Future<void> _showClientPasswordDialog(BuildContext context) async {
  await ClientPasswordAlert.showClientPasswordDialog(context);
}
