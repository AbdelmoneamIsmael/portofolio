import 'package:flutter/material.dart';
import 'package:portofolio/core/bloc/bloc_observer.dart';
import 'package:portofolio/core/const/app_const.dart';
import 'package:portofolio/core/const/enums.dart';

class SelectLayoutSCreen extends StatelessWidget {
  const SelectLayoutSCreen({
    super.key,
    required this.mobileBuilder,
    required this.tabletBuilder,
    required this.webBuilder,
    required this.webTabletBuilder,
  });
  final WidgetBuilder mobileBuilder, tabletBuilder, webBuilder;
  final WidgetBuilder webTabletBuilder;
  @override
  Widget build(BuildContext context) {
    kAppBarHeight = 80 + MediaQuery.of(context).padding.top;
    print('width is ${MediaQuery.sizeOf(context).width}');
    print('height is ${MediaQuery.sizeOf(context).height}');
    return LayoutBuilder(
      builder: (ctx, constraints) {
        final double width = MediaQuery.sizeOf(context).width; //500
        final double height = MediaQuery.sizeOf(context).height;

        if (width <= 480) {
          kDeviceType = ChoosenDeviceType.mobile;
          return mobileBuilder(context);
        }
        if (width <= 1070 && height <= 900) {
          kDeviceType = ChoosenDeviceType.tablet;

          PrintHelper('web tablet builder');
          return webTabletBuilder(context);
        } else if (width <= 1070) {
          kDeviceType = ChoosenDeviceType.tablet;

          return tabletBuilder(context);
        } else {
          kDeviceType = ChoosenDeviceType.web;
          return webBuilder(context);
        }
      },
    );
  }
}
