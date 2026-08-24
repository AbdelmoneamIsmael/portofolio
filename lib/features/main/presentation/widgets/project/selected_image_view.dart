import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:portofolio/features/main/domain/entities/projects.dart';

class SelectedIMageView extends StatelessWidget {
  const SelectedIMageView({
    super.key,
    required this.project,
    required this.selectedIndex,
  });

  final ProjectsEntity project;
  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final cacheW =
            (constraints.maxWidth * dpr).round().clamp(200, 1600);
        final cacheH =
            (constraints.maxHeight * dpr).round().clamp(200, 1600);

        return ClipRRect(
          borderRadius: BorderRadius.circular(20.r),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            child: Image.asset(
              project.screenShots![selectedIndex],
              key: ValueKey(selectedIndex),
              fit: BoxFit.contain,
              cacheWidth: cacheW,
              cacheHeight: cacheH,
              filterQuality: FilterQuality.medium,
            )
                .animate()
                .fadeIn(duration: const Duration(milliseconds: 280)),
          ),
        );
      },
    );
  }
}
