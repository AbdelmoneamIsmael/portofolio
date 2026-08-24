import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:portofolio/core/const/app_const.dart';
import 'package:portofolio/core/layout/select_layout_screen.dart';
import 'package:portofolio/features/main/presentation/view/intro_name.dart';
import 'package:portofolio/features/main/presentation/widgets/developer_image.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key, this.scrollController});

  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    return SelectLayoutSCreen(
      mobileBuilder: (context) =>
          _MobileHeaderView(scrollController: scrollController),
      tabletBuilder: (context) =>
          _TabletHeaderView(scrollController: scrollController),
      webBuilder: (context) =>
          _WebHeaderView(scrollController: scrollController),
      webTabletBuilder: (context) =>
          _WebTabletHeaderView(scrollController: scrollController),
    );
  }
}

class _ParallaxLayer extends StatelessWidget {
  const _ParallaxLayer({
    required this.scrollController,
    required this.factor,
    required this.child,
  });

  final ScrollController? scrollController;
  final double factor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final controller = scrollController;
    if (controller == null) return child;

    return ListenableBuilder(
      listenable: controller,
      child: child,
      builder: (context, child) {
        final offset =
            controller.hasClients ? controller.offset * factor : 0.0;
        return Transform.translate(
          offset: Offset(0, offset),
          child: child,
        );
      },
    );
  }
}

class _WebTabletHeaderView extends StatelessWidget {
  const _WebTabletHeaderView({required this.scrollController});

  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height - kAppBarHeight,
      width: MediaQuery.sizeOf(context).width,
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          SizedBox(height: 24.h),
          Expanded(
            flex: 3,
            child: _ParallaxLayer(
              scrollController: scrollController,
              factor: 0.3,
              child: SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.7,
                child: const IntroNameWebTablet(),
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: _ParallaxLayer(
              scrollController: scrollController,
              factor: -0.2,
              child: const DEveloperImage(),
            ),
          ),
        ],
      ),
    );
  }
}

class _MobileHeaderView extends StatelessWidget {
  const _MobileHeaderView({required this.scrollController});

  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height - kAppBarHeight,
      width: MediaQuery.sizeOf(context).width,
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          SizedBox(height: 24.h),
          Expanded(
            flex: 5,
            child: _ParallaxLayer(
              scrollController: scrollController,
              factor: 0.3,
              child: const IntroName(),
            ),
          ),
          Expanded(
            flex: 5,
            child: _ParallaxLayer(
              scrollController: scrollController,
              factor: -0.2,
              child: const DEveloperImage(),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabletHeaderView extends StatelessWidget {
  const _TabletHeaderView({required this.scrollController});

  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height - kAppBarHeight,
      width: MediaQuery.sizeOf(context).width,
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          SizedBox(height: 24.h),
          Expanded(
            flex: 5,
            child: _ParallaxLayer(
              scrollController: scrollController,
              factor: 0.3,
              child: SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.7,
                child: const IntroName(),
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: _ParallaxLayer(
              scrollController: scrollController,
              factor: -0.2,
              child: const DEveloperImage(),
            ),
          ),
        ],
      ),
    );
  }
}

class _WebHeaderView extends StatelessWidget {
  const _WebHeaderView({required this.scrollController});

  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height - kAppBarHeight,
      width: MediaQuery.sizeOf(context).width,
      padding: EdgeInsets.symmetric(horizontal: 80.w),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: _ParallaxLayer(
              scrollController: scrollController,
              factor: 0.3,
              child: const IntroName(),
            ),
          ),
          Expanded(
            flex: 5,
            child: _ParallaxLayer(
              scrollController: scrollController,
              factor: -0.2,
              child: const DEveloperImage(),
            ),
          ),
        ],
      ),
    );
  }
}
