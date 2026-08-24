import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:portofolio/core/const/app_const.dart';
import 'package:portofolio/core/const/enums.dart';
import 'package:portofolio/core/themes/styles/app_text_style.dart';
import 'package:portofolio/core/widgets/glass_container.dart';

class SkilWidget extends StatefulWidget {
  const SkilWidget({super.key, required this.title, required this.desc});
  final String title, desc;

  @override
  State<SkilWidget> createState() => _SkilWidgetState();
}

class _SkilWidgetState extends State<SkilWidget> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.02 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        alignment: Alignment.center,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15.r),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: primary.withOpacity(0.25),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : null,
          ),
          child: GlassContainer(
            padding: EdgeInsets.symmetric(
              horizontal: 20.w,
              vertical: 15.h,
            ),
            borderRadius: BorderRadius.circular(15.r),
            enableBlur: false,
            blur: 0,
            opacity: 0.12,
            borderWidth: _isHovered ? 1.5 : 1.0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '•   ',
                      style: AppTextStyles.bold(context).copyWith(
                        fontSize: 20.sp,
                        color: primary,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        widget.title,
                        style: AppTextStyles.bold(context).copyWith(
                          fontSize: switch (kDeviceType) {
                            ChoosenDeviceType.mobile => 16.sp,
                            ChoosenDeviceType.tablet => 20.sp,
                            ChoosenDeviceType.web => 20.sp,
                          },
                          color: primary,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 5.h),
                Text(
                  widget.desc,
                  textAlign: TextAlign.start,
                  style: AppTextStyles.medium(context).copyWith(
                    fontSize: switch (kDeviceType) {
                      ChoosenDeviceType.mobile => 14.sp,
                      ChoosenDeviceType.tablet => 16.sp,
                      ChoosenDeviceType.web => 16.sp,
                    },
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
