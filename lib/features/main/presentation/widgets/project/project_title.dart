import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:portofolio/core/const/app_const.dart';
import 'package:portofolio/core/const/enums.dart';
import 'package:portofolio/core/themes/styles/app_text_style.dart';
import 'package:portofolio/features/main/domain/entities/projects.dart';

class ProjectWidgetTitle extends StatelessWidget {
  const ProjectWidgetTitle({super.key, required this.project});

  final ProjectsEntity project;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Builder(
          builder: (context) {
            final size = switch (kDeviceType) {
              ChoosenDeviceType.mobile => 40.w,
              ChoosenDeviceType.tablet => 40.w,
              ChoosenDeviceType.web => 60.w,
            };
            final cache =
                (size * MediaQuery.devicePixelRatioOf(context)).round();
            return ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: Image.asset(
                project.image!,
                width: size,
                height: size,
                fit: BoxFit.cover,
                cacheWidth: cache,
                cacheHeight: cache,
                filterQuality: FilterQuality.medium,
              ),
            );
          },
        ),
        SizedBox(width: 20.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                project.title!,
                style: AppTextStyles.bold(context).copyWith(
                  fontSize: switch (kDeviceType) {
                    ChoosenDeviceType.mobile => 20.sp,
                    ChoosenDeviceType.tablet => 20.sp,
                    ChoosenDeviceType.web => 40.sp,
                  },
                ),
              ),
              const SizedBox(height: 10),
              Text(
                project.description!,
                style: AppTextStyles.regular(context).copyWith(
                  fontSize: switch (kDeviceType) {
                    ChoosenDeviceType.mobile => 12.sp,
                    ChoosenDeviceType.tablet => 14.sp,
                    ChoosenDeviceType.web => 16.sp,
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
