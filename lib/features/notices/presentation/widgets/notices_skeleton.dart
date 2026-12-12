import 'package:flutter/material.dart';
import 'package:notice101/app/theme/app_theme.dart';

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
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  late final Animation<double> _opacity = Tween<double>(
    begin: 0.45,
    end: 1,
  ).animate(_pulse);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return Semantics(
      label: widget.semanticLabel,
      liveRegion: true,
      child: ExcludeSemantics(
        child: FadeTransition(
          opacity: _opacity,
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
    final color = context.colors.surfaceContainerHighest;

    return Row(
      children: [
        _Block(width: 48, height: 48, radius: spacing.radius, color: color),
        SizedBox(width: spacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Block(height: 12, radius: spacing.xs, color: color),
              SizedBox(height: spacing.sm),
              FractionallySizedBox(
                widthFactor: 0.6,
                child: _Block(height: 10, radius: spacing.xs, color: color),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Block extends StatelessWidget {
  const _Block({
    required this.height,
    required this.radius,
    required this.color,
    this.width,
  });

  final double? width;
  final double height;
  final double radius;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
