// Flutter imports:
import 'package:flutter/material.dart';

/// A centered, fixed size progress indicator.
///
/// Used instead of a bare [CircularProgressIndicator], which expands to the
/// full size of its parent when placed in a tightly constrained pane.
class LoadingIndicator extends StatelessWidget {
  final double size;

  const LoadingIndicator({super.key, this.size = 48});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: size,
        height: size,
        child: const CircularProgressIndicator(),
      ),
    );
  }
}
