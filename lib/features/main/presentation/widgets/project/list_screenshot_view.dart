import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:portofolio/core/layout/select_layout_screen.dart';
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

class _ThumbImage extends StatelessWidget {
  const _ThumbImage({
    required this.path,
    required this.isSelected,
    required this.onTap,
    required this.margin,
    required this.radius,
  });

  final String path;
  final bool isSelected;
  final VoidCallback onTap;
  final EdgeInsetsGeometry margin;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final cacheSize = (140 * dpr).round().clamp(80, 320);

    return GestureDetector(
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          margin: margin,
          decoration: BoxDecoration(
            border: Border.all(
              color: isSelected ? primary : Colors.transparent,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(radius),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: primary.withOpacity(0.4),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ]
                : null,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(radius),
            child: AnimatedScale(
              scale: isSelected ? 1.04 : 1.0,
              duration: const Duration(milliseconds: 220),
              child: Image.asset(
                path,
                fit: BoxFit.cover,
                cacheWidth: cacheSize,
                cacheHeight: cacheSize,
                filterQuality: FilterQuality.medium,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ListOfSCreenShotsMobile extends StatelessWidget {
  const _ListOfSCreenShotsMobile({
    required this.project,
    required this.selectedIndex,
    required this.onImageSelected,
  });

  final ProjectsEntity project;
  final int selectedIndex;
  final ValueChanged<int> onImageSelected;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: project.screenShots!.length,
      itemBuilder: (context, index) {
        return AspectRatio(
          aspectRatio: 1,
          child: _ThumbImage(
            path: project.screenShots![index],
            isSelected: selectedIndex == index,
            onTap: () => onImageSelected(index),
            margin: EdgeInsets.only(right: 8.w),
            radius: 10.r,
          ),
        );
      },
    );
  }
}

class _ListOfSCreenShotsTablet extends StatelessWidget {
  const _ListOfSCreenShotsTablet({
    required this.project,
    required this.selectedIndex,
    required this.onImageSelected,
  });

  final ProjectsEntity project;
  final int selectedIndex;
  final ValueChanged<int> onImageSelected;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: project.screenShots!.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: AspectRatio(
            aspectRatio: 1,
            child: _ThumbImage(
              path: project.screenShots![index],
              isSelected: selectedIndex == index,
              onTap: () => onImageSelected(index),
              margin: EdgeInsets.zero,
              radius: 16.r,
            ),
          ),
        );
      },
    );
  }
}

class _ListOfSCreenShotsWeb extends StatelessWidget {
  const _ListOfSCreenShotsWeb({
    required this.project,
    required this.selectedIndex,
    required this.onImageSelected,
  });

  final ProjectsEntity project;
  final int selectedIndex;
  final ValueChanged<int> onImageSelected;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: project.screenShots!.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: AspectRatio(
            aspectRatio: 1,
            child: _ThumbImage(
              path: project.screenShots![index],
              isSelected: selectedIndex == index,
              onTap: () => onImageSelected(index),
              margin: EdgeInsets.zero,
              radius: 16.r,
            ),
          ),
        );
      },
    );
  }
}
