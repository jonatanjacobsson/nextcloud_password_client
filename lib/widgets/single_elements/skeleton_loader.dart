// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';

// Project imports:
import 'package:nextcloud_password_client/themes/nc_design.dart';

/// Animates a shimmering highlight over its child - the child paints the
/// static skeleton shapes, this widget sweeps a light band across them.
class NcSkeleton extends StatefulWidget {
  final Widget child;

  const NcSkeleton({super.key, required this.child});

  @override
  State<NcSkeleton> createState() => _NcSkeletonState();
}

class _NcSkeletonState extends State<NcSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color highlight = context.ncColors.brightness == Brightness.light
        ? Colors.white.withValues(alpha: 0.8)
        : Colors.white.withValues(alpha: 0.07);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [Colors.transparent, highlight, Colors.transparent],
              stops: const [0.35, 0.5, 0.65],
              transform: _SlidingGradientTransform(_controller.value),
            ).createShader(bounds);
          },
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

class _SlidingGradientTransform extends GradientTransform {
  final double slidePercent;

  const _SlidingGradientTransform(this.slidePercent);

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(
        bounds.width * (slidePercent * 3 - 1.5), 0, 0);
  }
}

/// One grey placeholder shape.
class SkeletonBox extends StatelessWidget {
  final double? width;
  final double height;
  final double? widthFactor;
  final bool circle;

  const SkeletonBox({
    super.key,
    this.width,
    this.widthFactor,
    this.height = 12,
    this.circle = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget box = Container(
      width: circle ? height : width,
      height: height,
      decoration: BoxDecoration(
        color: context.ncColors.backgroundDark,
        shape: circle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius:
            circle ? null : BorderRadius.circular(NcDimens.radiusSmall),
      ),
    );

    if (widthFactor != null) {
      box = FractionallySizedBox(
        widthFactor: widthFactor,
        alignment: Alignment.centerLeft,
        child: box,
      );
    }

    return box;
  }
}

/// Skeleton for the navigation tree: rows shaped like nav items.
class NavigationSkeleton extends StatelessWidget {
  const NavigationSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    const List<double> widths = [0.5, 0.55, 0.4, 0.45, 0.35, 0.55, 0.4, 0.5];

    return NcSkeleton(
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        physics: const NeverScrollableScrollPhysics(),
        itemCount: widths.length,
        itemBuilder: (context, index) {
          return SizedBox(
            height: NcDimens.elementHeight,
            child: Row(
              children: [
                const SkeletonBox(circle: true, height: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: SkeletonBox(widthFactor: widths[index], height: 12),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Skeleton for the password list plus a "fetching passwords" chip.
class PasswordListSkeleton extends StatelessWidget {
  const PasswordListSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    NcColors nc = context.ncColors;

    return Stack(
      children: [
        NcSkeleton(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // column header
              Container(
                height: 44,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: const Row(
                  children: [
                    Expanded(flex: 3, child: SkeletonBox(width: 60, height: 10)),
                    Expanded(flex: 3, child: SkeletonBox(width: 50, height: 10)),
                    Expanded(flex: 2, child: SkeletonBox(width: 55, height: 10)),
                    Expanded(flex: 2, child: SkeletonBox(width: 40, height: 10)),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 14,
                  itemBuilder: (context, index) {
                    return Container(
                      height: 46,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          const SkeletonBox(circle: true, height: 28),
                          const SizedBox(width: 12),
                          Expanded(
                            flex: 3,
                            child: SkeletonBox(
                                widthFactor: index.isEven ? 0.55 : 0.7,
                                height: 12),
                          ),
                          Expanded(
                            flex: 3,
                            child: SkeletonBox(
                                widthFactor: index % 3 == 0 ? 0.5 : 0.65,
                                height: 12),
                          ),
                          const Expanded(
                            flex: 2,
                            child: SkeletonBox(width: 40, height: 12),
                          ),
                          const Expanded(
                            flex: 2,
                            child: SkeletonBox(widthFactor: 0.6, height: 12),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        // fetching message, kept outside the shimmer mask
        Positioned.fill(
          child: Center(
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                color: nc.mainBackground,
                borderRadius: BorderRadius.circular(NcDimens.radiusPill),
                border: Border.all(color: nc.border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: nc.primaryElement,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    AppLocalizations.of(context)!.fetchingPasswords,
                    style: TextStyle(
                      fontSize: NcDimens.fontSizeSmall,
                      color: nc.textMaxcontrast,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Skeleton for the details sidebar.
class DetailsSkeleton extends StatelessWidget {
  const DetailsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return NcSkeleton(
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SkeletonBox(widthFactor: 0.6, height: 18),
            const SizedBox(height: 10),
            const SkeletonBox(widthFactor: 0.4, height: 10),
            const SizedBox(height: 24),
            const Row(
              children: [
                SkeletonBox(width: 52, height: 10),
                SizedBox(width: 16),
                SkeletonBox(width: 44, height: 10),
                SizedBox(width: 16),
                SkeletonBox(width: 48, height: 10),
              ],
            ),
            const SizedBox(height: 8),
            Divider(color: context.ncColors.border, height: 1),
            const SizedBox(height: 20),
            for (int i = 0; i < 4; i++) ...[
              const SkeletonBox(widthFactor: 0.3, height: 9),
              const SizedBox(height: 6),
              SkeletonBox(widthFactor: i.isEven ? 0.8 : 0.65, height: 13),
              const SizedBox(height: 18),
            ],
          ],
        ),
      ),
    );
  }
}
