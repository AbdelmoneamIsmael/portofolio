import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portofolio/core/const/app_const.dart';
import 'package:portofolio/features/main/presentation/cubit/main_state.dart';

class MainCubit extends Cubit<MainState> {
  MainCubit() : super(const MainState.initial());

  final ScrollController scrollController = ScrollController();
  final GlobalKey homeKey = GlobalKey();
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey projectsKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  bool _isScrolled = false;
  String _activeSection = 'home';
  bool _listenerAttached = false;

  bool get isScrolled => _isScrolled;
  String get activeSection => _activeSection;

  void initScrollListener() {
    if (_listenerAttached) return;
    if (!scrollController.hasClients) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!isClosed) initScrollListener();
      });
      return;
    }
    _listenerAttached = true;
    scrollController.addListener(_onScroll);
    _onScroll();
  }

  void _onScroll() {
    if (!scrollController.hasClients) return;

    final pixels = scrollController.offset;
    final maxScroll = scrollController.position.maxScrollExtent;

    final isScrolled = pixels > 50;
    if (_isScrolled != isScrolled) {
      _isScrolled = isScrolled;
      emit(MainState.scrolled(isScrolled));
    }

    if (maxScroll <= 0) return;

    final aboutOffset = _getScrollOffset(aboutKey);
    final projectsOffset = _getScrollOffset(projectsKey);
    final contactOffset = _getScrollOffset(contactKey);

    String nextSection;
    if (pixels >= maxScroll - 8 ||
        (contactOffset > 0 && pixels >= contactOffset - kAppBarHeight)) {
      nextSection = 'contact';
    } else if (projectsOffset > 0 && pixels >= projectsOffset - kAppBarHeight) {
      nextSection = 'projects';
    } else if (aboutOffset > 0 && pixels >= aboutOffset - kAppBarHeight) {
      nextSection = 'about';
    } else {
      nextSection = 'home';
    }

    if (_activeSection != nextSection) {
      _activeSection = nextSection;
      emit(MainState.activeSectionChanged(_activeSection));
    }
  }

  /// Offset relative to scroll content (stable across scroll).
  double _getScrollOffset(GlobalKey key) {
    final context = key.currentContext;
    if (context == null) return 0;

    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return 0;

    final position = box.localToGlobal(Offset.zero);
    return position.dy + scrollController.offset;
  }

  void scrollToSection(String section) {
    final keyMap = {
      'home': homeKey,
      'about': aboutKey,
      'projects': projectsKey,
      'contact': contactKey,
    };
    if (_activeSection != section) {
      _activeSection = section;
      emit(MainState.activeSectionChanged(_activeSection));
    }

    final key = keyMap[section];
    final ctx = key?.currentContext;
    if (ctx == null) return;

    final target = (_getScrollOffset(key!) - kAppBarHeight)
        .clamp(0.0, scrollController.position.maxScrollExtent);
    scrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Future<void> close() {
    if (_listenerAttached) {
      scrollController.removeListener(_onScroll);
    }
    scrollController.dispose();
    return super.close();
  }
}
