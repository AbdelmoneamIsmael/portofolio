import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portofolio/features/main/presentation/cubit/main_cubit.dart';
import 'package:portofolio/features/main/presentation/pages/body_view.dart';
import 'package:portofolio/features/main/presentation/pages/portofolio_app_bar.dart';
import 'package:portofolio/features/main/presentation/view/drawer_view.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<MainCubit>().initScrollListener();
    });
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MainCubit>();
    return Scaffold(
      endDrawer: const DrawerView(),
      key: cubit.scaffoldKey,
      body: Stack(
        fit: StackFit.expand,
        children: [
          SingleChildScrollView(
            controller: cubit.scrollController,
            child: BodyView(scrollController: cubit.scrollController),
          ),
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: PortofolioAppBar(),
          ),
        ],
      ),
    );
  }
}
