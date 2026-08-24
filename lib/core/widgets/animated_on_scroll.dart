import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:visibility_detector/visibility_detector.dart';

class AnimatedOnScroll extends StatefulWidget {
  const AnimatedOnScroll({
    super.key,
    required this.child,
    this.delay = const Duration(milliseconds: 0),
    this.duration = const Duration(milliseconds: 600),
    this.offset = const Offset(0, 30),
    this.fade = true,
    this.slide = true,
    this.scale = false,
    this.curve = Curves.easeOut,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Offset offset;
  final bool fade;
  final bool slide;
  final bool scale;
  final Curve curve;

  @override
  State<AnimatedOnScroll> createState() => _AnimatedOnScrollState();
}

class _AnimatedOnScrollState extends State<AnimatedOnScroll> {
  bool _visible = false;
  bool _played = false;

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('aos_${identityHashCode(this)}'),
      onVisibilityChanged: (info) {
        if (_played) return;
        if (info.visibleFraction > 0.05) {
          _played = true;
          if (mounted) setState(() => _visible = true);
        }
      },
      child: _visible
          ? _buildAnimated(widget.child)
          : Opacity(
              opacity: 0,
              child: widget.child,
            ),
    );
  }

  Widget _buildAnimated(Widget child) {
    var animated = child.animate(
      delay: widget.delay,
    );

    if (widget.fade) {
      animated = animated.fadeIn(
        duration: widget.duration,
        curve: widget.curve,
      );
    }

    if (widget.slide) {
      animated = animated.slide(
        duration: widget.duration,
        begin: Offset(
          widget.offset.dx / 100,
          widget.offset.dy / 100,
        ),
        end: Offset.zero,
        curve: widget.curve,
      );
    }

    if (widget.scale) {
      animated = animated.scale(
        duration: widget.duration,
        begin: const Offset(0.92, 0.92),
        end: const Offset(1, 1),
        curve: widget.curve,
      );
    }

    return animated;
  }
}
