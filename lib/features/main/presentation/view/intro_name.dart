import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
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
    final isTablet = kDeviceType == ChoosenDeviceType.tablet;
    final primary = Theme.of(context).primaryColor;

    return Column(
      mainAxisAlignment:
          isTablet ? MainAxisAlignment.center : MainAxisAlignment.start,
      crossAxisAlignment:
          isTablet ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        const Spacer(),
        AnimatedOnScroll(
          delay: const Duration(milliseconds: 100),
          offset: const Offset(0, 24),
          child: Text(
            'hello'.tr(),
            style: AppTextStyles.bold(context).copyWith(
              fontSize: switch (kDeviceType) {
                ChoosenDeviceType.mobile => 18.sp,
                ChoosenDeviceType.tablet => 24.sp,
                ChoosenDeviceType.web => 28.sp,
              },
              letterSpacing: 0.5,
            ),
          ),
        ),
        SizedBox(height: 12.h),
        AnimatedOnScroll(
          delay: const Duration(milliseconds: 200),
          offset: const Offset(0, 24),
          child: GradientText(
            'full_name'.tr(),
            textAlign: isTablet ? TextAlign.center : TextAlign.start,
            style: AppTextStyles.semiBold(context).copyWith(
              fontSize: switch (kDeviceType) {
                ChoosenDeviceType.mobile => 28.sp,
                ChoosenDeviceType.tablet => 48.sp,
                ChoosenDeviceType.web => 64.sp,
              },
              height: 1.15,
            ),
            animate: true,
          ),
        ),
        SizedBox(height: 12.h),
        AnimatedOnScroll(
          delay: const Duration(milliseconds: 300),
          offset: const Offset(0, 24),
          child: Text(
            'jop_title'.tr(),
            style: AppTextStyles.semiBold(context).copyWith(
              fontSize: switch (kDeviceType) {
                ChoosenDeviceType.mobile => 16.sp,
                ChoosenDeviceType.tablet => 18.sp,
                ChoosenDeviceType.web => 24.sp,
              },
              color: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.color
                  ?.withOpacity(0.85),
            ),
          ),
        ),
        if (kDeviceType != ChoosenDeviceType.mobile) ...[
          SizedBox(height: 32.h),
          AnimatedOnScroll(
            delay: const Duration(milliseconds: 400),
            offset: const Offset(0, 24),
            child: Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48.h,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            Assets.icons.whatsapp,
                            fit: BoxFit.scaleDown,
                            width: 22.w,
                            colorFilter: const ColorFilter.mode(
                              Colors.white,
                              BlendMode.srcIn,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Flexible(
                            child: FittedBox(
                              child: Text('get_project'.tr()),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: SizedBox(
                    height: 48.h,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: primary,
                        side: BorderSide(color: primary, width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.file_open, size: 20),
                          SizedBox(width: 10.w),
                          Flexible(child: Text('my_cv'.tr())),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 28.h),
          AnimatedOnScroll(
            delay: const Duration(milliseconds: 500),
            offset: const Offset(0, 24),
            child: Center(
              child: Wrap(
                spacing: 24.w,
                runSpacing: 12.h,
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
        ],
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
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Spacer(),
        AnimatedOnScroll(
          delay: const Duration(milliseconds: 100),
          offset: const Offset(0, 24),
          child: Text(
            'hello'.tr(),
            style: AppTextStyles.bold(context).copyWith(fontSize: 24.sp),
          ),
        ),
        SizedBox(height: 12.h),
        AnimatedOnScroll(
          delay: const Duration(milliseconds: 200),
          offset: const Offset(0, 24),
          child: GradientText(
            'full_name'.tr(),
            textAlign: TextAlign.center,
            style: AppTextStyles.semiBold(context).copyWith(
              fontSize: 44.sp,
              height: 1.15,
            ),
            animate: true,
          ),
        ),
        SizedBox(height: 12.h),
        AnimatedOnScroll(
          delay: const Duration(milliseconds: 300),
          offset: const Offset(0, 24),
          child: Text(
            'jop_title'.tr(),
            textAlign: TextAlign.center,
            style: AppTextStyles.semiBold(context).copyWith(fontSize: 18.sp),
          ),
        ),
        const Spacer(),
      ],
    );
  }
}
