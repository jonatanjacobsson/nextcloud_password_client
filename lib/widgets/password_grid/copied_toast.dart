// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:nextcloud_password_client/themes/nc_design.dart';

/// A short lived "Copied!" bubble that floats above the grid cell the user
/// just double clicked. Only one bubble is on screen at a time: copying again
/// replaces the running one.
class CopiedToast {
  CopiedToast._();

  static OverlayEntry? _entry;

  /// Shows [message] with its bottom edge [gap] pixels above [anchor], the
  /// global position that was clicked.
  static void show(
    BuildContext context,
    String message,
    Offset anchor, {
    double gap = 26,
  }) {
    OverlayState? overlay = Overlay.maybeOf(context, rootOverlay: true);

    if (overlay == null) {
      return;
    }

    dismiss();

    NcColors ncColors = context.ncColors;

    late final OverlayEntry entry;

    entry = OverlayEntry(
      builder: (_) => Positioned(
        left: anchor.dx,
        top: anchor.dy - gap,
        // places the bubble centered on, and fully above, the anchor
        child: FractionalTranslation(
          translation: const Offset(-0.5, -1),
          child: _CopiedBubble(
            message: message,
            ncColors: ncColors,
            // an outgoing bubble must never take a newer one down with it
            onDismissed: () => _dismiss(entry),
          ),
        ),
      ),
    );

    _entry = entry;

    overlay.insert(entry);
  }

  /// Takes a visible bubble off screen immediately. Safe to call when there is
  /// none.
  static void dismiss() => _dismiss(_entry);

  static void _dismiss(OverlayEntry? entry) {
    if (entry == null || !identical(_entry, entry)) {
      return;
    }

    entry.remove();

    _entry = null;
  }
}

/// The bubble itself: fades in, holds, fades out and then reports back so the
/// overlay entry can be disposed.
class _CopiedBubble extends StatefulWidget {
  const _CopiedBubble({
    required this.message,
    required this.ncColors,
    required this.onDismissed,
  });

  final String message;
  final NcColors ncColors;
  final VoidCallback onDismissed;

  @override
  State<_CopiedBubble> createState() => _CopiedBubbleState();
}

class _CopiedBubbleState extends State<_CopiedBubble>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );

  late final Animation<double> _opacity = TweenSequence<double>([
    TweenSequenceItem(
      tween: Tween<double>(
        begin: 0,
        end: 1,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: 12,
    ),
    TweenSequenceItem(tween: ConstantTween<double>(1), weight: 66),
    TweenSequenceItem(
      tween: Tween<double>(
        begin: 1,
        end: 0,
      ).chain(CurveTween(curve: Curves.easeIn)),
      weight: 22,
    ),
  ]).animate(_controller);

  late final Animation<Offset> _slide =
      Tween<Offset>(begin: const Offset(0, 0.4), end: Offset.zero).animate(
        CurvedAnimation(
          parent: _controller,
          curve: const Interval(0, 0.12, curve: Curves.easeOut),
        ),
      );

  @override
  void initState() {
    super.initState();

    _controller.addStatusListener((AnimationStatus status) {
      if (status == AnimationStatus.completed) {
        widget.onDismissed();
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    NcColors ncColors = widget.ncColors;

    return IgnorePointer(
      child: FadeTransition(
        opacity: _opacity,
        child: SlideTransition(
          position: _slide,
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: NcDimens.baseline * 2.5,
                vertical: NcDimens.baseline,
              ),
              decoration: BoxDecoration(
                color: ncColors.primaryElement,
                borderRadius: BorderRadius.circular(NcDimens.radiusPill),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                widget.message,
                style: TextStyle(
                  fontSize: NcDimens.fontSizeSmall,
                  fontWeight: FontWeight.w600,
                  color: ncColors.primaryElementText,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
