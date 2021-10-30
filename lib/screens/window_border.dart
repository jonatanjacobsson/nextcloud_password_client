import 'package:bitsdojo_window/bitsdojo_window.dart';
import 'package:flutter/material.dart';

Widget getWindowBorder(Widget body) {
  return WindowBorder(
      color: const Color(0xFF805306),
      width: 1,
      child: Row(children: [getRightSide(body)]));
}

const borderColor = Color(0xFF805306);

const sidebarColor = Color(0xFFF6A00C);

Widget getRightSide(Widget body) {
  return Expanded(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        WindowTitleBarBox(
          child: Row(
            children: [
              const TextButton(
                  onPressed: startSettincsScreen, child: Text("settings")),
              Expanded(child: MoveWindow()),
              WindowButtons()
            ],
          ),
        ),
        Expanded(child: body),
      ],
    ),
  );
}

final buttonColors = WindowButtonColors(
    iconNormal: Color(0xFF805306),
    mouseOver: Color(0xFFF6A00C),
    mouseDown: Color(0xFF805306),
    iconMouseOver: Color(0xFF805306),
    iconMouseDown: Color(0xFFFFD500));

final closeButtonColors = WindowButtonColors(
    mouseOver: Color(0xFFD32F2F),
    mouseDown: Color(0xFFB71C1C),
    iconNormal: const Color(0xFF805306),
    iconMouseOver: Colors.white);

class WindowButtons extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        WindowButton(
          iconBuilder: (buttonContext) =>
              MaximizeIcon(color: buttonContext.iconColor),
        ),
        MinimizeWindowButton(colors: buttonColors),
        MaximizeWindowButton(colors: buttonColors),
        CloseWindowButton(colors: closeButtonColors),
      ],
    );
  }
}

startSettincsScreen() {}
