import 'package:flutter/material.dart';
import 'package:notice101/core/design_system/design_system.dart';

/// Grey placeholder rows that gently pulse while notices load.
class NoticesSkeleton extends StatefulWidget {
  const NoticesSkeleton({
    required this.semanticLabel,
    this.itemCount = 5,
    super.key,
  });

  /// Read out by screen readers instead of the grey shapes.
  final String semanticLabel;
  final int itemCount;

  @override
  State<NoticesSkeleton> createState() => _NoticesSkeletonState();
}

class _NoticesSkeletonState extends State<NoticesSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(vsync: this);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The pulse speed comes from the theme, which is only readable here.
    final duration = context.motion.pulse;
    if (_pulse.duration != duration) {
      _pulse
        ..duration = duration
        ..repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final opacity = context.opacity;

    return Semantics(
      label: widget.semanticLabel,
      liveRegion: true,
      child: ExcludeSemantics(
        child: FadeTransition(
          opacity: Tween<double>(
            begin: opacity.skeletonDim,
            end: opacity.full,
          ).animate(_pulse),
          child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.all(spacing.lg),
            itemCount: widget.itemCount,
            separatorBuilder: (_, _) => SizedBox(height: spacing.lg),
            itemBuilder: (_, _) => const NoticeSkeletonRow(),
          ),
        ),
      ),
    );
  }
}

class NoticeSkeletonRow extends StatelessWidget {
  const NoticeSkeletonRow({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final sizes = context.sizes;
    final radius = context.radius;

    return Row(
      children: [
        _Block(
          width: sizes.skeletonAvatar,
          height: sizes.skeletonAvatar,
          radius: radius.md,
        ),
        SizedBox(width: spacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Block(height: sizes.skeletonLine, radius: radius.xs),
              SizedBox(height: spacing.sm),
              FractionallySizedBox(
                widthFactor: sizes.skeletonLineShortFactor,
                child: _Block(
                  height: sizes.skeletonLineShort,
                  radius: radius.xs,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Block extends StatelessWidget {
  const _Block({required this.height, required this.radius, this.width});

  final double? width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: context.colors.skeleton,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
