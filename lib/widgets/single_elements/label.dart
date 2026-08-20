// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:nextcloud_password_client/themes/nc_design.dart';

/// Nextcloud form label: 13px, medium weight, maxcontrast color.
/// An optional [style] can override any of the defaults.
class Label extends StatelessWidget {
  final String text;
  final TextStyle? style;

  const Label(this.text, {this.style, super.key});

  @override
  Widget build(BuildContext context) {
    final TextStyle base = TextStyle(
      fontSize: NcDimens.fontSizeSmall,
      fontWeight: FontWeight.w500,
      color: context.ncColors.textMaxcontrast,
    );

    return Text(text, style: style == null ? base : base.merge(style));
  }
}
