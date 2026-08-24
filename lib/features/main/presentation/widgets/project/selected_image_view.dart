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
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        // boxShadow: [
        //   BoxShadow(
        //     color: Theme.of(context).primaryColor.withOpacity(0.2),
        //     blurRadius: 20,
        //     spreadRadius: 5,
        //   ),
        // ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child:
            Image.asset(
                  project.screenShots![selectedIndex],
                  fit: BoxFit.scaleDown,
                )
                .animate(key: ValueKey(selectedIndex))
                .fadeIn(duration: const Duration(milliseconds: 500))
                .scale(begin: const Offset(1.1, 1.1), end: const Offset(1, 1)),
      ),
    );
  }
}
