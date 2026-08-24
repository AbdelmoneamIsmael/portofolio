import 'package:flutter/material.dart';
import 'package:portofolio/core/const/app_const.dart';
import 'package:portofolio/core/const/enums.dart';

/// Resolves layout once. Nested uses should pass [updateGlobals]: false
/// so device type / app bar height are not rewritten mid-tree.
class SelectLayoutSCreen extends StatelessWidget {
  const SelectLayoutSCreen({
    super.key,
    required this.mobileBuilder,
    required this.tabletBuilder,
    required this.webBuilder,
    required this.webTabletBuilder,
    this.updateGlobals = false,
  });

  final WidgetBuilder mobileBuilder, tabletBuilder, webBuilder;
  final WidgetBuilder webTabletBuilder;
  final bool updateGlobals;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (ctx, constraints) {
        final double width = MediaQuery.sizeOf(context).width;
        final double height = MediaQuery.sizeOf(context).height;

        final ChoosenDeviceType type;
        final Widget child;

        if (width <= 480) {
          type = ChoosenDeviceType.mobile;
          child = mobileBuilder(context);
        } else if (width <= 1070 && height <= 900) {
          type = ChoosenDeviceType.tablet;
          child = webTabletBuilder(context);
        } else if (width <= 1070) {
          type = ChoosenDeviceType.tablet;
          child = tabletBuilder(context);
        } else {
          type = ChoosenDeviceType.web;
          child = webBuilder(context);
        }

        if (updateGlobals) {
          kDeviceType = type;
          kAppBarHeight = 80 + MediaQuery.of(context).padding.top;
        }

        return child;
      },
    );
  }
}
