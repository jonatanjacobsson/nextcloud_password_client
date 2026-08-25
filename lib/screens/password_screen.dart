// Flutter imports:
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Package imports:
import 'package:multi_split_view/multi_split_view.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/controller/textfield_controller.dart';
import 'package:nextcloud_password_client/provider/nextcloud_auth_provider.dart';
import 'package:nextcloud_password_client/provider/nextcloud_provider.dart';
import 'package:nextcloud_password_client/screens/password_detail_screen.dart';
import 'package:nextcloud_password_client/screens/password_folder_screen.dart';
import 'package:nextcloud_password_client/screens/password_grid_screen.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/credentials_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/widgets/dialogs/client_password_dialog.dart';

class PasswordScreen extends StatefulWidget {
  const PasswordScreen({super.key});

  @override
  State<StatefulWidget> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen>
    with WidgetsBindingObserver {
  MultiSplitViewController? folderSplitController;
  List<LogicalKeyboardKey> shortcut = [];
  MultiSplitViewController? passwordSplitController;

  @override
  void initState() {
    HardwareKeyboard().addHandler(_handleKeyDown);
    WidgetsBinding.instance.addObserver(this);
    ViewState viewState = context.read<ViewState>();

    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (context.read<CredentialsViewModel>().clientPassword.isNotEmpty) {
        if (!viewState.clientAuthenticated) {
          await showClientPasswordDialog(context);
        }
      }

      if (context.mounted) {
        if (await NextcloudAuthProvider().checkConnectivity()) {
          await relogin(context);
        }

        NextcloudProvider().retrieveObjects(
          context,
          context.read<ConfigViewModel>().$refreshRateInSeconds,
        );
      }

      if (context.mounted) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          TextFieldController.searchFocusNode.requestFocus();
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    NcColors nc = context.ncColors;

    if (folderSplitController == null) {
      // Nextcloud layout: pixel sized navigation and details sidebar with a
      // flexible content area between them. Persisted values from older
      // versions were flex factors - anything outside a plausible pixel
      // range falls back to the Nextcloud defaults.
      double navigationSize = _sanitizeSize(
          context.read<ViewState>().folderSplitWeights[0],
          NcDimens.navigationWidth);
      double sidebarSize = _sanitizeSize(
          context.read<ViewState>().passwordSplitWeights[1],
          NcDimens.sidebarMinWidth + 80);

      passwordSplitController = MultiSplitViewController(
        areas: [
          Area(
            flex: 1,
            builder: (context, area) {
              return Container(
                color: context.ncColors.mainBackground,
                child: passwordGridScreen(context),
              );
            },
          ),
          Area(
            size: sidebarSize,
            min: NcDimens.sidebarMinWidth,
            max: NcDimens.sidebarMaxWidth + 120,
            builder: (context, area) {
              // details as a Nextcloud style right sidebar
              return Container(
                decoration: BoxDecoration(
                  color: context.ncColors.mainBackground,
                  border: Border(
                    left: BorderSide(color: context.ncColors.border),
                  ),
                ),
                child: passwordDetailScreen(context),
              );
            },
          ),
        ],
      );

      MultiSplitView passwordSplitView = MultiSplitView(
        onDividerDragEnd: (int i) => _savePasswordSplitWeights(context),
        axis: Axis.horizontal,
        controller: passwordSplitController,
      );

      folderSplitController = MultiSplitViewController(
        areas: [
          Area(
            size: navigationSize,
            min: 220,
            max: 440,
            builder: (context, area) {
              // Nextcloud style app navigation
              return Container(
                decoration: BoxDecoration(
                  color: context.ncColors.mainBackground,
                  border: Border(
                    right: BorderSide(color: context.ncColors.border),
                  ),
                ),
                child: passwordFolderScreen(context),
              );
            },
          ),
          Area(
            flex: 1,
            builder: (context, area) {
              return passwordSplitView;
            },
          ),
        ],
      );
    }

    MultiSplitView folderSplitView = MultiSplitView(
      controller: folderSplitController,
      onDividerDragEnd: (int i) => _saveFolderSplitWeights(context),
      axis: Axis.horizontal,
    );

    Widget content = Container(
      color: nc.mainBackground,
      child: MultiSplitViewTheme(
        data: MultiSplitViewThemeData(
          dividerThickness: 1,
          dividerPainter: DividerPainters.background(color: nc.border),
        ),
        child: folderSplitView,
      ),
    );

    return context.watch<ViewState>().clientAuthenticated ||
            context.read<CredentialsViewModel>().clientPassword.isEmpty
        ? Scaffold(body: content)
        : Scaffold(body: Container(color: nc.mainBackground));
  }

  bool _handleKeyDown(KeyEvent value) {
    if (value is KeyDownEvent) {
      final k = value.logicalKey;
      shortcut.add(k);
    }

    if (value is KeyUpEvent) {
      final k = value.logicalKey;
      shortcut.remove(k);
    }

    final bool ctrl = shortcut.contains(LogicalKeyboardKey.controlLeft) ||
        shortcut.contains(LogicalKeyboardKey.controlRight);

    // Let the search field (and other editors) handle typing and their own
    // copy shortcuts. Returning true here used to swallow every key event.
    if (TextFieldController.searchFocusNode.hasFocus) {
      return false;
    }

    if (ctrl && shortcut.contains(LogicalKeyboardKey.keyC)) {
      String passwordID = context.read<ViewState>().selectedPassword;
      KeyChain keyChain = context.read<ConfigViewModel>().keyChain;

      PasswordViewModel password = context
          .read<PasswordListViewModel>()
          .getPasswordById(passwordID);

      Clipboard.setData(
        ClipboardData(
          text: keyChain.decrypt(password.cseKey, password.password),
        ),
      );
      return true;
    }

    if (ctrl && shortcut.contains(LogicalKeyboardKey.keyB)) {
      String passwordID = context.read<ViewState>().selectedPassword;
      KeyChain keyChain = context.read<ConfigViewModel>().keyChain;

      PasswordViewModel password = context
          .read<PasswordListViewModel>()
          .getPasswordById(passwordID);

      Clipboard.setData(
        ClipboardData(
          text: keyChain.decrypt(password.cseKey, password.username),
        ),
      );
      return true;
    }
    return false;
  }

  Future<void> relogin(BuildContext context) async {
    await NextcloudProvider().handleRelogin(context);
  }

  Future<void> showClientPasswordDialog(BuildContext context) async {
    await ClientPasswordDialog.showClientPasswordDialog(context);
  }

  /// Interprets a persisted pane value as pixels, falling back to
  /// [fallback] for legacy flex factors or nonsense values.
  static double _sanitizeSize(double persisted, double fallback) {
    return (persisted >= 150 && persisted <= 1200) ? persisted : fallback;
  }

  void _savePasswordSplitWeights(BuildContext context) {
    context.read<ViewState>().passwordSplitWeights = [
      0,
      passwordSplitController!.areas[1].size ?? NcDimens.sidebarMinWidth + 80,
    ];
  }

  void _saveFolderSplitWeights(BuildContext context) {
    context.read<ViewState>().folderSplitWeights = [
      folderSplitController!.areas[0].size ?? NcDimens.navigationWidth,
      0,
    ];
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      NextcloudProvider().refreshVault(context);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    HardwareKeyboard().removeHandler(_handleKeyDown);
    super.dispose();
  }
}
