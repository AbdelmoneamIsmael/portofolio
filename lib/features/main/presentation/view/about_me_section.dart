import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:portofolio/core/extentions/padding_extention.dart';
import 'package:portofolio/core/themes/styles/app_text_style.dart';
import 'package:portofolio/core/widgets/animated_on_scroll.dart';
import 'package:portofolio/features/main/presentation/widgets/my_icons.dart';
import 'package:portofolio/features/main/presentation/widgets/section_title.dart';
import 'package:portofolio/gen/assets.gen.dart';

class AboutMeSection extends StatelessWidget {
  const AboutMeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedOnScroll(
          delay: const Duration(milliseconds: 100),
          offset: const Offset(0, 24),
          child: SectionTitle(
            title: 'about_me_title',
            icon: Assets.icons.about,
          ),
        ),
        SizedBox(height: 20.h),
        AnimatedOnScroll(
          delay: const Duration(milliseconds: 180),
          offset: const Offset(0, 24),
          child: Text(
            'about_me_desc'.tr(),
            style: AppTextStyles.medium(context).copyWith(
              fontSize: 15.sp,
              height: 1.55,
            ),
          ).withPadding(EdgeInsetsDirectional.only(start: 24.w)),
        ),
        SizedBox(height: 40.h),
        const AnimatedOnScroll(
          delay: Duration(milliseconds: 260),
          offset: Offset(0, 24),
          child: MyIcons(),
        ),
      ],
    );
  }
}
