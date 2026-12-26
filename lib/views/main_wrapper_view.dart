import 'package:flutter/material.dart';
import 'package:padhai/viewmodels/home_viewmodel.dart';
import 'package:padhai/viewmodels/main_wrapper_viewmodel.dart';
import 'package:padhai/views/chat_view.dart';
import 'package:padhai/views/home_view.dart';
import 'package:padhai/views/study_view.dart';
import 'package:padhai/views/widgets/law_bottom_nav_bar.dart';

class MainWrapperView extends StatefulWidget {
  const MainWrapperView({super.key});

  @override
  State<MainWrapperView> createState() => _MainWrapperViewState();
}

class _MainWrapperViewState extends State<MainWrapperView> {
  final MainWrapperViewModel _viewModel = MainWrapperViewModel();
  final HomeViewModel _homeViewModel = HomeViewModel();

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      HomeView(
        viewModel: _homeViewModel,
        onNavigateToStudy: () => _viewModel.switchToTab(1),
      ),
      const StudyView(),
      const ChatView(),
      const _ProfileComingSoon(),
    ];
  }

  @override
  void dispose() {
    _viewModel.dispose();
    _homeViewModel.dispose();
    super.dispose();
  }

  void _handleTabTap(int index) {
    _viewModel.switchToTab(index);
    if (index == 0) {
      _homeViewModel.loadLastStudied();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        return Scaffold(
          body: IndexedStack(index: _viewModel.currentIndex, children: _pages),
          bottomNavigationBar: LawBottomNavBar(
            currentIndex: _viewModel.currentIndex,
            onTap: _handleTabTap,
          ),
        );
      },
    );
  }
}

class _ProfileComingSoon extends StatelessWidget {
  const _ProfileComingSoon();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: colorScheme.secondary.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.person_outline,
                size: 80,
                color: colorScheme.secondary,
              ),
            ),
            const SizedBox(height: 30),
            Text(
              'Profile',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: colorScheme.secondary.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.construction,
                    color: colorScheme.secondary,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Coming Soon',
                    style: TextStyle(
                      color: colorScheme.secondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Thode time me aa jaiyega',
              style: TextStyle(
                fontSize: 14,
                color: colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
