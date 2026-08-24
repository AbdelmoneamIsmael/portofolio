import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:portofolio/core/themes/styles/app_text_style.dart';

class NavItem extends StatefulWidget {
  const NavItem({
    super.key,
    required this.label,
    required this.isActive,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final Widget? icon;

  @override
  State<NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<NavItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _isHovered ? 1.06 : 1.0,
          duration: const Duration(milliseconds: 180),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: widget.isActive
                  ? primary.withOpacity(0.2)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8.r),
              border: widget.isActive
                  ? Border.all(
                      color: primary.withOpacity(0.5),
                      width: 1,
                    )
                  : null,
            ),
            child: widget.icon ??
                Text(
                  widget.label,
                  style: AppTextStyles.bold(context).copyWith(
                    fontSize: 18.sp,
                    color: widget.isActive
                        ? primary
                        : Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                ),
          ),
        ),
      ),
    );
  }
}
