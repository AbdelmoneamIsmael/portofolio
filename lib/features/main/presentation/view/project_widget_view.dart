import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:photo_view/photo_view.dart';
import 'package:portofolio/core/const/app_const.dart';
import 'package:portofolio/core/const/enums.dart';
import 'package:portofolio/core/layout/select_layout_screen.dart';
import 'package:portofolio/core/themes/styles/app_text_style.dart';
import 'package:portofolio/core/widgets/glass_container.dart';
import 'package:portofolio/features/main/domain/entities/projects.dart';
import 'package:portofolio/features/main/presentation/widgets/project/project_widget.dart';

class ProjectWidgetView extends StatelessWidget {
  const ProjectWidgetView({super.key, required this.project});
  final ProjectsEntity project;

  @override
  Widget build(BuildContext context) {
    return SelectLayoutSCreen(
      mobileBuilder: (context) => ProjectWidgetMobileView(project: project),
      webTabletBuilder: (context) => ProjectWidgetTabletView(project: project),
      tabletBuilder: (context) => ProjectWidgetTabletView(project: project),
      webBuilder: (context) => ProjectWidgetWebView(project: project),
    );
  }
}
