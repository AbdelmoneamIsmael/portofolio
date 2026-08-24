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
      mobileBuilder: (context) => const _mobileProjectsView(),
      webTabletBuilder: (context) => const _tabletProjectsView(),
      tabletBuilder: (context) => const _tabletProjectsView(),
      webBuilder: (context) => const _webProjectsView(),
    );
  }
}

class _mobileProjectsView extends StatelessWidget {
  const _mobileProjectsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          AnimatedOnScroll(
            delay: const Duration(milliseconds: 200),
            offset: const Offset(0, 30),
            child: SectionTitle(
              title: 'projects_title',
              icon: Assets.icons.projects,
            ),
          ),
          SizedBox(height: 40.h),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: projects.length,
            itemBuilder: (context, index) {
              return AnimatedOnScroll(
                delay: Duration(milliseconds: 300 + (index * 150)),
                offset: const Offset(0, 50),
                scale: true,
                child: ProjectWidgetView(project: projects[index]),
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: 40.h);
            },
          ),
        ],
      ),
    );
  }
}

class _tabletProjectsView extends StatelessWidget {
  const _tabletProjectsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 80.w, vertical: 40.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          AnimatedOnScroll(
            delay: const Duration(milliseconds: 200),
            offset: const Offset(0, 30),
            child: SectionTitle(
              title: 'projects_title',
              icon: Assets.icons.projects,
            ),
          ),
          SizedBox(height: 60.h),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: projects.length,
            itemBuilder: (context, index) {
              return AnimatedOnScroll(
                delay: Duration(milliseconds: 300 + (index * 150)),
                offset: const Offset(0, 50),
                scale: true,
                child: ProjectWidgetView(project: projects[index]),
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: 40.h);
            },
          ),
        ],
      ),
    );
  }
}

class _webProjectsView extends StatelessWidget {
  const _webProjectsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 80.w, vertical: 40.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          AnimatedOnScroll(
            delay: const Duration(milliseconds: 200),
            offset: const Offset(0, 30),
            child: SectionTitle(
              title: 'projects_title',
              icon: Assets.icons.projects,
            ),
          ),
          SizedBox(height: 60.h),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: projects.length,
            itemBuilder: (context, index) {
              return AnimatedOnScroll(
                delay: Duration(milliseconds: 300 + (index * 150)),
                offset: const Offset(0, 50),
                scale: true,
                child: ProjectWidgetView(project: projects[index]),
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: 40.h);
            },
          ),
        ],
      ),
    );
  }
}
