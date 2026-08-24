import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:portofolio/core/themes/styles/app_text_style.dart';
import 'package:portofolio/core/widgets/animated_on_scroll.dart';
import 'package:portofolio/core/widgets/gradient_button.dart';
import 'package:portofolio/core/widgets/glass_container.dart';
import 'package:portofolio/features/main/presentation/widgets/labeled_text_field.dart';

class ContactMeSection extends StatelessWidget {
  const ContactMeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 600.w),
          child: AnimatedOnScroll(
            delay: const Duration(milliseconds: 100),
            offset: const Offset(0, 30),
            child: GlassContainer(
              padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 36.h),
              borderRadius: BorderRadius.circular(24.r),
              enableBlur: false,
              blur: 0,
              opacity: 0.14,
              borderWidth: 1.2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Contact',
                    textAlign: TextAlign.center,
                    style:
                        AppTextStyles.bold(context).copyWith(fontSize: 28.sp),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    "Interested in working together? Let's have a conversation.",
                    textAlign: TextAlign.center,
                    style: AppTextStyles.lablell(context).copyWith(
                      fontSize: 15.sp,
                      height: 1.4,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  SizedBox(height: 32.h),
                  LabeledTextField(label: 'name'.tr()),
                  SizedBox(height: 20.h),
                  LabeledTextField(label: 'email'.tr()),
                  SizedBox(height: 20.h),
                  LabeledTextField(label: 'message'.tr(), maxLines: 5),
                  SizedBox(height: 32.h),
                  GradientButton(
                    text: 'send_message'.tr(),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
