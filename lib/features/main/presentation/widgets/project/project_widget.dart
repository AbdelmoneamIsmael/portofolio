import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:photo_view/photo_view.dart';
import 'package:portofolio/core/const/app_const.dart';
import 'package:portofolio/core/const/enums.dart';
import 'package:portofolio/core/widgets/glass_container.dart';
import 'package:portofolio/features/main/domain/entities/projects.dart';
import 'package:portofolio/features/main/presentation/widgets/project/list_screenshot_view.dart';
import 'package:portofolio/features/main/presentation/widgets/project/project_title.dart';
import 'package:portofolio/features/main/presentation/widgets/project/selected_image_view.dart';

class ProjectWidgetWebView extends StatefulWidget {
  const ProjectWidgetWebView({super.key, required this.project});
  final ProjectsEntity project;

  @override
  State<ProjectWidgetWebView> createState() => _ProjectWidgetWebViewState();
}

class _ProjectWidgetWebViewState extends State<ProjectWidgetWebView> {
  bool _isHovered = false;
  int _selectedImageIndex = 0;

  void _onImageSelected(int index) {
    setState(() => _selectedImageIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: AnimatedSlide(
          offset: Offset(0, _isHovered ? -0.015 : 0),
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          child: AnimatedScale(
            scale: _isHovered ? 1.015 : 1.0,
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            alignment: Alignment.center,
            child: GlassContainer(
              padding: EdgeInsets.symmetric(
                horizontal: switch (kDeviceType) {
                  ChoosenDeviceType.mobile => 20.sp,
                  ChoosenDeviceType.tablet => 20.sp,
                  ChoosenDeviceType.web => 40.sp,
                },
                vertical: 20.h,
              ),
              borderRadius: BorderRadius.circular(20.r),
              enableBlur: false,
              blur: 0,
              opacity: 0.14,
              borderWidth: _isHovered ? 1.8 : 1.2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProjectWidgetTitle(project: widget.project),
                  SizedBox(height: 24.h),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          flex: 4,
                          child: SelectedIMageView(
                            project: widget.project,
                            selectedIndex: _selectedImageIndex,
                          ),
                        ),
                        SizedBox(width: 32.w),
                        Expanded(
                          child: ListOfSCreenShots(
                            project: widget.project,
                            selectedIndex: _selectedImageIndex,
                            onImageSelected: _onImageSelected,
                          ),
                        ),
                      ],
                    ),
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

class ProjectWidgetMobileView extends StatefulWidget {
  const ProjectWidgetMobileView({super.key, required this.project});
  final ProjectsEntity project;

  @override
  State<ProjectWidgetMobileView> createState() =>
      _ProjectWidgetMobileViewState();
}

class _ProjectWidgetMobileViewState extends State<ProjectWidgetMobileView> {
  int _selectedImageIndex = 0;

  void _onImageSelected(int index) {
    setState(() => _selectedImageIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      borderRadius: BorderRadius.circular(20.r),
      enableBlur: false,
      blur: 0,
      opacity: 0.14,
      borderWidth: 1.2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ProjectWidgetTitle(project: widget.project),
          SizedBox(height: 20.h),
          AspectRatio(
            aspectRatio: 9 / 16,
            child: InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return Container(
                      height: MediaQuery.of(context).size.height,
                      width: MediaQuery.of(context).size.width,
                      color: Colors.black,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close, color: Colors.white),
                          ),
                          SizedBox(height: 10.h),
                          Expanded(
                            child: PhotoView(
                              imageProvider: AssetImage(
                                widget.project
                                    .screenShots![_selectedImageIndex],
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),
                        ],
                      ),
                    );
                  },
                );
              },
              child: SelectedIMageView(
                project: widget.project,
                selectedIndex: _selectedImageIndex,
              ),
            ),
          ),
          SizedBox(height: 16.h),
          SizedBox(
            height: 72.h,
            child: ListOfSCreenShots(
              project: widget.project,
              selectedIndex: _selectedImageIndex,
              onImageSelected: _onImageSelected,
            ),
          ),
        ],
      ),
    );
  }
}

class ProjectWidgetTabletView extends StatefulWidget {
  const ProjectWidgetTabletView({super.key, required this.project});
  final ProjectsEntity project;

  @override
  State<ProjectWidgetTabletView> createState() =>
      _ProjectWidgetTabletViewState();
}

class _ProjectWidgetTabletViewState extends State<ProjectWidgetTabletView> {
  bool _isHovered = false;
  int _selectedImageIndex = 0;

  void _onImageSelected(int index) {
    setState(() => _selectedImageIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: AnimatedSlide(
          offset: Offset(0, _isHovered ? -0.015 : 0),
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          child: AnimatedScale(
            scale: _isHovered ? 1.015 : 1.0,
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            alignment: Alignment.center,
            child: GlassContainer(
              padding: EdgeInsets.symmetric(horizontal: 20.sp, vertical: 20.h),
              borderRadius: BorderRadius.circular(20.r),
              enableBlur: false,
              blur: 0,
              opacity: 0.14,
              borderWidth: _isHovered ? 1.8 : 1.2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProjectWidgetTitle(project: widget.project),
                  SizedBox(height: 24.h),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          flex: 4,
                          child: SelectedIMageView(
                            project: widget.project,
                            selectedIndex: _selectedImageIndex,
                          ),
                        ),
                        SizedBox(width: 32.w),
                        Expanded(
                          child: ListOfSCreenShots(
                            project: widget.project,
                            selectedIndex: _selectedImageIndex,
                            onImageSelected: _onImageSelected,
                          ),
                        ),
                      ],
                    ),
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
