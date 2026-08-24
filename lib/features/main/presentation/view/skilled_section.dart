import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:portofolio/core/widgets/animated_on_scroll.dart';
import 'package:portofolio/features/main/presentation/widgets/section_title.dart';
import 'package:portofolio/features/main/presentation/widgets/skilled_widget.dart';
import 'package:portofolio/gen/assets.gen.dart';

class SkilledSection extends StatelessWidget {
  const SkilledSection({super.key});

  static const _skills = [
    (
      titleKey: 'skill_one',
      desc:
          'Flutter, Dart, Swift, Multi-Platform Development (Android & iOS), Native Mobile Integration',
    ),
    (
      titleKey: 'skill_two',
      desc:
          'OOP, SOLID Principles, Clean Architecture, Clean Code, MVVM, MVC, Bloc Pattern, GetX, Dependency Injection',
    ),
    (
      titleKey: 'skill_three',
      desc:
          'RESTful APIs, Firebase (Auth, Firestore, Cloud Messaging, Storage), Supabase, GraphQL, WebSocket (SignalR)',
    ),
    (
      titleKey: 'skill_four',
      desc:
          'Bloc/Cubit, GetX, Provider, Riverpod, App Flavors, Advanced UI/UX Implementation',
    ),
    (
      titleKey: 'skill_five',
      desc:
          'Git/GitHub, CI/CD Pipelines, Testing & Debugging, Google Play Store, Apple App Store, AppGallery, Fastlane',
    ),
    (
      titleKey: 'skill_six',
      desc:
          'Data Structures & Algorithms, Google Maps API, Payment Gateway Integration (Stripe, PayPal), Push Notifications, Geolocation Services',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedOnScroll(
          delay: const Duration(milliseconds: 100),
          offset: const Offset(0, 24),
          child: SectionTitle(title: 'skill_title', icon: Assets.icons.skills),
        ),
        SizedBox(height: 20.h),
        ..._skills.asMap().entries.map((entry) {
          final index = entry.key;
          final skill = entry.value;
          return Padding(
            padding: EdgeInsets.only(bottom: 10.h),
            child: AnimatedOnScroll(
              delay: Duration(milliseconds: 80 + (index * 60)),
              offset: const Offset(0, 24),
              child: SkilWidget(
                title: skill.titleKey.tr(),
                desc: skill.desc,
              ),
            ),
          );
        }),
      ],
    );
  }
}
