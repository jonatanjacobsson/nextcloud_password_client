import 'package:flutter/material.dart';
import 'package:multi_split_view/multi_split_view.dart';
import 'package:nextcloud_password_client/provider/nextcloud_provider.dart';
import 'package:nextcloud_password_client/screens/password_detail_screen.dart';
import 'package:nextcloud_password_client/screens/password_folder_screen.dart';
import 'package:nextcloud_password_client/screens/password_grid_screen.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/widgets/dialogues/client_password_dialogue.dart';
import 'package:provider/provider.dart';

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
  void initState() {
    ViewState viewState = context.read<ViewState>();
    super.initState();
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      if (viewState.relogin) {
        Future.wait([relogin(context)]);
      }
      if (context.read<CredentialsViewModel>().clientPassword.isNotEmpty) {
        if (!viewState.clientAuthenticated) {
          Future.wait([showClientPasswordDialog(context)]);
        }
      }
      NextcloudProvider.retrieveObjects(context);
    });
  }

  @override
  Widget build(BuildContext context) {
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
            dividerThickness: 1,
            dividerPainter: DividerPainters.background(color: Colors.white)));

    return context.watch<ViewState>().clientAuthenticated ||
            context.read<CredentialsViewModel>().clientPassword.isEmpty
        ? Scaffold(body: theme)
        : const Scaffold(body: SizedBox.shrink());
  }

  Future<void> relogin(BuildContext context) async {
    await NextcloudProvider.handleRelogin(context);
  }

  Future<void> showClientPasswordDialog(BuildContext context) async {
    await ClientPasswordDialogue.showClientPasswordDialogue(context);
  }
}
