import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:portofolio/core/const/app_const.dart';
import 'package:portofolio/core/const/enums.dart';
import 'package:portofolio/core/layout/select_layout_screen.dart';
import 'package:portofolio/core/themes/styles/app_text_style.dart';
import 'package:portofolio/features/main/domain/entities/projects.dart';

class ListOfSCreenShots extends StatelessWidget {
  const ListOfSCreenShots({
    super.key,
    required this.project,
    required this.selectedIndex,
    required this.onImageSelected,
  });

  final ProjectsEntity project;
  final int selectedIndex;
  final ValueChanged<int> onImageSelected;

  @override
  Widget build(BuildContext context) {
    return SelectLayoutSCreen(
      mobileBuilder: (context) => _ListOfSCreenShotsMobile(
        project: project,
        selectedIndex: selectedIndex,
        onImageSelected: onImageSelected,
      ),
      webTabletBuilder: (context) => _ListOfSCreenShotsTablet(
        project: project,
        selectedIndex: selectedIndex,
        onImageSelected: onImageSelected,
      ),
      tabletBuilder: (context) => _ListOfSCreenShotsTablet(
        project: project,
        selectedIndex: selectedIndex,
        onImageSelected: onImageSelected,
      ),
      webBuilder: (context) => _ListOfSCreenShotsWeb(
        project: project,
        selectedIndex: selectedIndex,
        onImageSelected: onImageSelected,
      ),
    );
  }
}

class _ListOfSCreenShotsMobile extends StatelessWidget {
  const _ListOfSCreenShotsMobile({
    super.key,
    required this.project,
    required this.selectedIndex,
    required this.onImageSelected,
  });
  final ProjectsEntity project;
  final int selectedIndex;
  final ValueChanged<int> onImageSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: project.screenShots!.asMap().entries.map((entry) {
          final index = entry.key;
          final image = entry.value;
          final isSelected = selectedIndex == index;

          return AspectRatio(
            aspectRatio: 1,
            child: GestureDetector(
              onTap: () => onImageSelected(index),
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  margin: EdgeInsets.only(right: 8.w),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isSelected
                          ? Theme.of(context).primaryColor
                          : Colors.transparent,
                      width: 2.w,
                    ),
                    borderRadius: BorderRadius.circular(10.r),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: Theme.of(
                                context,
                              ).primaryColor.withOpacity(0.5),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ]
                        : null,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10.r),
                    child: Image.asset(image, fit: BoxFit.scaleDown)
                        .animate(target: isSelected ? 1 : 0)
                        .scale(
                          begin: const Offset(1, 1),
                          end: const Offset(1.05, 1.05),
                        ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _ListOfSCreenShotsTablet extends StatelessWidget {
  const _ListOfSCreenShotsTablet({
    super.key,
    required this.project,
    required this.selectedIndex,
    required this.onImageSelected,
  });
  final ProjectsEntity project;
  final int selectedIndex;
  final ValueChanged<int> onImageSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: project.screenShots!.asMap().entries.map((entry) {
          final index = entry.key;
          final image = entry.value;
          final isSelected = selectedIndex == index;

          return AspectRatio(
            aspectRatio: 1,
            child: GestureDetector(
              onTap: () => onImageSelected(index),
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  margin: EdgeInsets.only(right: 20.w),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isSelected
                          ? Theme.of(context).primaryColor
                          : Colors.transparent,
                      width: 2.w,
                    ),
                    borderRadius: BorderRadius.circular(20.r),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: Theme.of(
                                context,
                              ).primaryColor.withOpacity(0.5),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ]
                        : null,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20.r),
                    child: Image.asset(image, fit: BoxFit.scaleDown)
                        .animate(target: isSelected ? 1 : 0)
                        .scale(
                          begin: const Offset(1, 1),
                          end: const Offset(1.05, 1.05),
                        ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _ListOfSCreenShotsWeb extends StatelessWidget {
  const _ListOfSCreenShotsWeb({
    super.key,
    required this.project,
    required this.selectedIndex,
    required this.onImageSelected,
  });
  final ProjectsEntity project;
  final int selectedIndex;
  final ValueChanged<int> onImageSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: project.screenShots!.asMap().entries.map((entry) {
          final index = entry.key;
          final image = entry.value;
          final isSelected = selectedIndex == index;

          return AspectRatio(
            aspectRatio: 1,
            child: GestureDetector(
              onTap: () => onImageSelected(index),
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  margin: EdgeInsets.only(right: 20.w),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isSelected
                          ? Theme.of(context).primaryColor
                          : Colors.transparent,
                      width: 2.w,
                    ),
                    borderRadius: BorderRadius.circular(20.r),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: Theme.of(
                                context,
                              ).primaryColor.withOpacity(0.5),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ]
                        : null,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20.r),
                    child: Image.asset(image, fit: BoxFit.scaleDown)
                        .animate(target: isSelected ? 1 : 0)
                        .scale(
                          begin: const Offset(1, 1),
                          end: const Offset(1.05, 1.05),
                        ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
