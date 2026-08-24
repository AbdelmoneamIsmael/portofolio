import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:portofolio/gen/assets.gen.dart';

class DEveloperImage extends StatefulWidget {
  const DEveloperImage({super.key});

  @override
  State<DEveloperImage> createState() => _DEveloperImageState();
}

class _DEveloperImageState extends State<DEveloperImage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _floatingAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );
    _floatingAnimation = Tween<double>(begin: 0, end: -15).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final size = MediaQuery.sizeOf(context);
    final cacheW = (size.width * 0.6 * dpr).round().clamp(200, 1400);
    final cacheH = (size.height * 0.7 * dpr).round().clamp(200, 1600);

    final background = Image.asset(
      Assets.images.developerBkImageDark.path,
      fit: BoxFit.cover,
      cacheWidth: cacheW,
      cacheHeight: cacheH,
      filterQuality: FilterQuality.medium,
    )
        .animate()
        .fadeIn(duration: const Duration(milliseconds: 800))
        .scale(begin: const Offset(1.05, 1.05), end: const Offset(1, 1));

    final portrait = Image.asset(
      Assets.images.developer.path,
      cacheWidth: cacheW,
      cacheHeight: cacheH,
      filterQuality: FilterQuality.medium,
    )
        .animate()
        .fadeIn(
          delay: const Duration(milliseconds: 400),
          duration: const Duration(milliseconds: 800),
        )
        .slideY(
          begin: 0.15,
          end: 0,
          duration: const Duration(milliseconds: 800),
        );

    return Stack(
      fit: StackFit.expand,
      children: [
        background,
        AnimatedBuilder(
          animation: _floatingAnimation,
          child: portrait,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, _floatingAnimation.value),
              child: child,
            );
          },
        ),
      ],
    );
  }
}
