import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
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
    setState(() {
      _selectedImageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          transform: Matrix4.identity()
            ..translate(0.0, _isHovered ? -10.0 : 0.0)
            ..scale(_isHovered ? 1.02 : 1.0),
          child:
              GlassContainer(
                    padding: EdgeInsets.symmetric(
                      horizontal: switch (kDeviceType) {
                        ChoosenDeviceType.mobile => 20.sp,
                        ChoosenDeviceType.tablet => 20.sp,
                        ChoosenDeviceType.web => 40.sp,
                      },
                      vertical: 20.h,
                    ),
                    borderRadius: BorderRadius.circular(20.r),
                    blur: 10.0,
                    opacity: 0.15,
                    borderWidth: 1.5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ProjectWidgetTitle(project: widget.project),
                        SizedBox(height: 40.h),
                        SizedBox(height: 30.h),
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
                              SizedBox(width: 40.w),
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
                  )
                  .animate(target: _isHovered ? 1 : 0)
                  .shimmer(
                    delay: const Duration(milliseconds: 200),
                    duration: const Duration(milliseconds: 1000),
                    color: Theme.of(context).primaryColor.withOpacity(0.1),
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
  bool _isHovered = false;
  int _selectedImageIndex = 0;

  void _onImageSelected(int index) {
    setState(() {
      _selectedImageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 100 / 150,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          transform: Matrix4.identity()
            ..translate(0.0, _isHovered ? -10.0 : 0.0)
            ..scale(_isHovered ? 1.02 : 1.0),
          child:
              GlassContainer(
                    padding: EdgeInsets.symmetric(
                      horizontal: switch (kDeviceType) {
                        ChoosenDeviceType.mobile => 20.sp,
                        ChoosenDeviceType.tablet => 20.sp,
                        ChoosenDeviceType.web => 40.sp,
                      },
                      vertical: 20.h,
                    ),
                    borderRadius: BorderRadius.circular(20.r),
                    blur: 10.0,
                    opacity: 0.15,
                    borderWidth: 1.5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ProjectWidgetTitle(project: widget.project),
                        SizedBox(height: 40.h),
                        Expanded(
                          child: Column(
                            children: [
                              Expanded(
                                flex: 4,
                                child: InkWell(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return Container(
                                          height: MediaQuery.of(
                                            context,
                                          ).size.height,
                                          width: MediaQuery.of(
                                            context,
                                          ).size.width,
                                          color: Colors.black,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              IconButton(
                                                onPressed: () {
                                                  Navigator.pop(context);
                                                },
                                                icon: const Icon(
                                                  Icons.close,
                                                  color: Colors.white,
                                                ),
                                              ),
                                              SizedBox(height: 10.h),
                                              Expanded(
                                                child: AspectRatio(
                                                  aspectRatio: 1,
                                                  child: PhotoView(
                                                    imageProvider: AssetImage(
                                                      widget
                                                          .project
                                                          .screenShots![_selectedImageIndex],
                                                    ),
                                                    // CachedNetworkImageProvider(
                                                    //   "${url.contains("http") ? "" : appModel.baseUrl}$url",
                                                    // ),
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
                              SizedBox(height: 40.h),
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
                  )
                  .animate(target: _isHovered ? 1 : 0)
                  .shimmer(
                    delay: const Duration(milliseconds: 200),
                    duration: const Duration(milliseconds: 1000),
                    color: Theme.of(context).primaryColor.withOpacity(0.1),
                  ),
        ),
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
    setState(() {
      _selectedImageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          transform: Matrix4.identity()
            ..translate(0.0, _isHovered ? -10.0 : 0.0)
            ..scale(_isHovered ? 1.02 : 1.0),
          child:
              GlassContainer(
                    padding: EdgeInsets.symmetric(
                      horizontal: switch (kDeviceType) {
                        ChoosenDeviceType.mobile => 20.sp,
                        ChoosenDeviceType.tablet => 20.sp,
                        ChoosenDeviceType.web => 40.sp,
                      },
                      vertical: 20.h,
                    ),
                    borderRadius: BorderRadius.circular(20.r),
                    blur: 10.0,
                    opacity: 0.15,
                    borderWidth: 1.5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ProjectWidgetTitle(project: widget.project),
                        SizedBox(height: 40.h),
                        SizedBox(height: 30.h),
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
                              SizedBox(width: 40.w),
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
                  )
                  .animate(target: _isHovered ? 1 : 0)
                  .shimmer(
                    delay: const Duration(milliseconds: 200),
                    duration: const Duration(milliseconds: 1000),
                    color: Theme.of(context).primaryColor.withOpacity(0.1),
                  ),
        ),
      ),
    );
  }
}
