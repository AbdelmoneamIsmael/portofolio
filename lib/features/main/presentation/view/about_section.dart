import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:portofolio/core/layout/select_layout_screen.dart';
import 'package:portofolio/core/themes/colors/colors.dart';
import 'package:portofolio/core/widgets/animated_on_scroll.dart';
import 'package:portofolio/features/main/presentation/view/about_me_section.dart';
import 'package:portofolio/features/main/presentation/view/skilled_section.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SelectLayoutSCreen(
      mobileBuilder: (context) => const _MobileAbout(),
      webTabletBuilder: (context) => const _TabletAbout(),
      tabletBuilder: (context) => const _TabletAbout(),
      webBuilder: (context) => const _WebAbout(),
    );
  }
}

class _MobileAbout extends StatelessWidget {
  const _MobileAbout();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? LightColors.backgroundColor2
            : LightColors.backgroundColor,
      ),
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 48.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedOnScroll(
            delay: Duration(milliseconds: 100),
            offset: Offset(-40, 0),
            child: SkilledSection(),
          ),
          SizedBox(height: 40.h),
          AnimatedOnScroll(
            delay: Duration(milliseconds: 180),
            offset: Offset(40, 0),
            child: AboutMeSection(),
          ),
        ],
      ),
    );
  }
}

class _TabletAbout extends StatelessWidget {
  const _TabletAbout();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? LightColors.backgroundColor2
            : LightColors.backgroundColor,
      ),
      padding: EdgeInsets.symmetric(horizontal: 80.w, vertical: 56.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Expanded(
            child: AnimatedOnScroll(
              delay: Duration(milliseconds: 100),
              offset: Offset(-40, 0),
              child: SkilledSection(),
            ),
          ),
          SizedBox(width: 40.w),
          const Expanded(
            child: AnimatedOnScroll(
              delay: Duration(milliseconds: 180),
              offset: Offset(40, 0),
              child: AboutMeSection(),
            ),
          ),
        ],
      ),
    );
  }
}

class _WebAbout extends StatelessWidget {
  const _WebAbout();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? LightColors.backgroundColor2
            : LightColors.backgroundColor,
      ),
      padding: EdgeInsets.symmetric(horizontal: 80.w, vertical: 64.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Expanded(
            child: AnimatedOnScroll(
              delay: Duration(milliseconds: 100),
              offset: Offset(-40, 0),
              child: SkilledSection(),
            ),
          ),
          SizedBox(width: 48.w),
          const Expanded(
            child: AnimatedOnScroll(
              delay: Duration(milliseconds: 180),
              offset: Offset(40, 0),
              child: AboutMeSection(),
            ),
          ),
        ],
      ),
    );
  }
}
