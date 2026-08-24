import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:portofolio/core/layout/select_layout_screen.dart';
import 'package:portofolio/core/widgets/animated_on_scroll.dart';
import 'package:portofolio/features/main/domain/entities/projects.dart';
import 'package:portofolio/features/main/presentation/view/project_widget_view.dart';
import 'package:portofolio/features/main/presentation/widgets/section_title.dart';
import 'package:portofolio/gen/assets.gen.dart';

class ProjectsView extends StatelessWidget {
  const ProjectsView({super.key});

  @override
  Widget build(BuildContext context) {
    return SelectLayoutSCreen(
      mobileBuilder: (context) => const _MobileProjectsView(),
      webTabletBuilder: (context) => const _TabletProjectsView(),
      tabletBuilder: (context) => const _TabletProjectsView(),
      webBuilder: (context) => const _WebProjectsView(),
    );
  }
}

class _MobileProjectsView extends StatelessWidget {
  const _MobileProjectsView();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedOnScroll(
            delay: const Duration(milliseconds: 120),
            offset: const Offset(0, 30),
            child: SectionTitle(
              title: 'projects_title',
              icon: Assets.icons.projects,
            ),
          ),
          SizedBox(height: 32.h),
          ...List.generate(projects.length, (index) {
            return Padding(
              padding: EdgeInsets.only(bottom: 32.h),
              child: AnimatedOnScroll(
                delay: Duration(milliseconds: 80 + (index * 80)),
                offset: const Offset(0, 40),
                scale: true,
                child: RepaintBoundary(
                  child: ProjectWidgetView(project: projects[index]),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _TabletProjectsView extends StatelessWidget {
  const _TabletProjectsView();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 80.w, vertical: 40.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedOnScroll(
            delay: const Duration(milliseconds: 120),
            offset: const Offset(0, 30),
            child: SectionTitle(
              title: 'projects_title',
              icon: Assets.icons.projects,
            ),
          ),
          SizedBox(height: 48.h),
          ...List.generate(projects.length, (index) {
            return Padding(
              padding: EdgeInsets.only(bottom: 40.h),
              child: AnimatedOnScroll(
                delay: Duration(milliseconds: 80 + (index * 80)),
                offset: const Offset(0, 40),
                scale: true,
                child: RepaintBoundary(
                  child: ProjectWidgetView(project: projects[index]),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _WebProjectsView extends StatelessWidget {
  const _WebProjectsView();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 80.w, vertical: 40.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedOnScroll(
            delay: const Duration(milliseconds: 120),
            offset: const Offset(0, 30),
            child: SectionTitle(
              title: 'projects_title',
              icon: Assets.icons.projects,
            ),
          ),
          SizedBox(height: 48.h),
          ...List.generate(projects.length, (index) {
            return Padding(
              padding: EdgeInsets.only(bottom: 40.h),
              child: AnimatedOnScroll(
                delay: Duration(milliseconds: 80 + (index * 80)),
                offset: const Offset(0, 40),
                scale: true,
                child: RepaintBoundary(
                  child: ProjectWidgetView(project: projects[index]),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
