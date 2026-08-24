import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:portofolio/core/const/app_const.dart';
import 'package:portofolio/core/const/enums.dart';
import 'package:portofolio/core/themes/styles/app_text_style.dart';
import 'package:portofolio/core/widgets/gradient_text.dart';
import 'package:portofolio/core/widgets/animated_on_scroll.dart';
import 'package:portofolio/features/main/presentation/widgets/social_buttons.dart';
import 'package:portofolio/gen/assets.gen.dart';

class IntroName extends StatelessWidget {
  const IntroName({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: kDeviceType == ChoosenDeviceType.tablet
          ? MainAxisAlignment.center
          : MainAxisAlignment.start,
      crossAxisAlignment: kDeviceType == ChoosenDeviceType.tablet
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      spacing: 20.sp,
      children: [
        const Spacer(),
        AnimatedOnScroll(
          delay: const Duration(milliseconds: 200),
          offset: const Offset(0, 30),
          child: Text(
            'hello'.tr(),
            style: AppTextStyles.bold(context).copyWith(
              fontSize: switch (kDeviceType) {
                ChoosenDeviceType.mobile => 20.sp,
                ChoosenDeviceType.tablet => 30.sp,
                ChoosenDeviceType.web => 40.sp,
              },
            ),
          ),
        ),
        AnimatedOnScroll(
          delay: const Duration(milliseconds: 400),
          offset: const Offset(0, 30),
          child: GradientText(
            'full_name'.tr(),
            textAlign: kDeviceType == ChoosenDeviceType.tablet
                ? TextAlign.center
                : TextAlign.start,
            style: AppTextStyles.semiBold(context).copyWith(
              fontSize: switch (kDeviceType) {
                ChoosenDeviceType.mobile => 30.sp,
                ChoosenDeviceType.tablet => 60.sp,
                ChoosenDeviceType.web => 80.sp,
              },
            ),
            animate: true,
          ),
        ),
        AnimatedOnScroll(
          delay: const Duration(milliseconds: 600),
          offset: const Offset(0, 30),
          child: Text(
            'jop_title'.tr(),
            style: AppTextStyles.semiBold(context).copyWith(
              fontSize: switch (kDeviceType) {
                ChoosenDeviceType.mobile => 20.sp,
                ChoosenDeviceType.tablet => 20.sp,
                ChoosenDeviceType.web => 30.sp,
              },
            ),
          ),
        ),
        const SizedBox(),
        const SizedBox(),
        if (kDeviceType != ChoosenDeviceType.mobile)
          AnimatedOnScroll(
            delay: const Duration(milliseconds: 800),
            offset: const Offset(0, 30),
            child: Row(
              spacing: 16.w,
              children: [
                Expanded(
                  child:
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).primaryColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Center(
                              child: SvgPicture.asset(
                                Assets.icons.whatsapp,
                                fit: BoxFit.scaleDown,
                                width: 24.w,
                                colorFilter: const ColorFilter.mode(
                                  Colors.white,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                            SizedBox(width: 20.w),
                            FittedBox(child: Text('get_project'.tr())),
                          ],
                        ),
                      ).animate().shimmer(
                        delay: const Duration(milliseconds: 1000),
                        duration: const Duration(milliseconds: 1500),
                        color: Colors.white.withOpacity(0.3),
                      ),
                ),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      foregroundColor: Theme.of(context).primaryColor,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                        side: BorderSide(
                          color: Theme.of(context).primaryColor,
                          width: 2,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.file_open),
                        SizedBox(width: 10.w),
                        Text('my_cv'.tr()),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        if (kDeviceType != ChoosenDeviceType.mobile) const SizedBox(),
        if (kDeviceType != ChoosenDeviceType.mobile) const SizedBox(),
        if (kDeviceType != ChoosenDeviceType.mobile)
          AnimatedOnScroll(
            delay: const Duration(milliseconds: 1000),
            offset: const Offset(0, 30),
            child: Center(
              child: Wrap(
                spacing: 30.w,
                crossAxisAlignment: WrapCrossAlignment.center,
                alignment: WrapAlignment.center,
                children: [
                  SocialButton(icon: Assets.icons.github, onTap: () {}),
                  SocialButton(icon: Assets.icons.linkedin, onTap: () {}),
                  SocialButton(icon: Assets.icons.face, onTap: () {}),
                ],
              ),
            ),
          ),
        const Spacer(),
      ],
    );
  }
}

class IntroNameWebTablet extends StatelessWidget {
  const IntroNameWebTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: kDeviceType == ChoosenDeviceType.tablet
          ? MainAxisAlignment.center
          : MainAxisAlignment.start,
      crossAxisAlignment: kDeviceType == ChoosenDeviceType.tablet
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      spacing: 20.sp,
      children: [
        const Spacer(),
        AnimatedOnScroll(
          delay: const Duration(milliseconds: 200),
          offset: const Offset(0, 30),
          child: Text(
            'hello'.tr(),
            style: AppTextStyles.bold(context).copyWith(
              fontSize: switch (kDeviceType) {
                ChoosenDeviceType.mobile => 20.sp,
                ChoosenDeviceType.tablet => 30.sp,
                ChoosenDeviceType.web => 40.sp,
              },
            ),
          ),
        ),
        AnimatedOnScroll(
          delay: const Duration(milliseconds: 400),
          offset: const Offset(0, 30),
          child: GradientText(
            'full_name'.tr(),
            textAlign: kDeviceType == ChoosenDeviceType.tablet
                ? TextAlign.center
                : TextAlign.start,
            style: AppTextStyles.semiBold(context).copyWith(
              fontSize: switch (kDeviceType) {
                ChoosenDeviceType.mobile => 30.sp,
                ChoosenDeviceType.tablet => 50.sp,
                ChoosenDeviceType.web => 80.sp,
              },
            ),
            animate: true,
          ),
        ),
        AnimatedOnScroll(
          delay: const Duration(milliseconds: 600),
          offset: const Offset(0, 30),
          child: Text(
            'jop_title'.tr(),
            style: AppTextStyles.semiBold(context).copyWith(
              fontSize: switch (kDeviceType) {
                ChoosenDeviceType.mobile => 20.sp,
                ChoosenDeviceType.tablet => 20.sp,
                ChoosenDeviceType.web => 30.sp,
              },
            ),
          ),
        ),
        const SizedBox(),

        const Spacer(),
      ],
    );
  }
}
