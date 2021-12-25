import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

final copyPasswordKeySet = LogicalKeySet(
  Platform.isMacOS ? LogicalKeyboardKey.meta : LogicalKeyboardKey.control,
  LogicalKeyboardKey.keyC,
);

final copyUserKeySet = LogicalKeySet(
  Platform.isMacOS ? LogicalKeyboardKey.meta : LogicalKeyboardKey.control,
  LogicalKeyboardKey.keyB,
);

class CopyPasswordIntent extends Intent {}

class CopyUserIntent extends Intent {}

class CopyToClipboard extends StatelessWidget {
  const CopyToClipboard({
    required Key key,
    required this.child,
    required this.onCopyPassword,
    required this.onCopyUser,
  }) : super(key: key);
  final Widget child;
  final VoidCallback onCopyPassword;
  final VoidCallback onCopyUser;

  @override
  Widget build(BuildContext context) {
    GestureDetector();
    return FocusableActionDetector(
      autofocus: true,
      shortcuts: {
        copyPasswordKeySet: CopyPasswordIntent(),
        copyUserKeySet: CopyUserIntent(),
      },
      actions: {
        CopyPasswordIntent:
            CallbackAction(onInvoke: (e) => onCopyPassword.call()),
        CopyUserIntent: CallbackAction(onInvoke: (e) => onCopyUser.call()),
      },
      child: child,
    );
  }
}
