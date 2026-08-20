// Dart imports:
import 'dart:ui' show AppExitResponse;

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/utils/view_state.dart';

/// Runs the app closing routine (dropping unsaved credentials and local
/// copies, persisting the view state) when the native window close button
/// is used.
///
/// The custom title bar used to trigger this from its own close button;
/// with the native title bar the request arrives through the
/// [AppLifecycleListener.onExitRequested] hook instead.
class AppExitHandler extends StatefulWidget {
  final Widget child;

  const AppExitHandler({super.key, required this.child});

  @override
  State<AppExitHandler> createState() => _AppExitHandlerState();
}

class _AppExitHandlerState extends State<AppExitHandler> {
  late final AppLifecycleListener _listener;
  bool _closing = false;

  @override
  void initState() {
    super.initState();

    _listener = AppLifecycleListener(
      onExitRequested: () async {
        if (!_closing) {
          _closing = true;
          await context.read<ViewState>().handleAppClosing(context);
        }

        return AppExitResponse.exit;
      },
    );
  }

  @override
  void dispose() {
    _listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
