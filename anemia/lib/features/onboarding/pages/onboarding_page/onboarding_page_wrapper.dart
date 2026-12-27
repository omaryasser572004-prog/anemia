import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/routing/app_routes.dart';
import 'bloc/bloc.dart';
import 'onboarding_page.dart';

final class OnboardingPageWrapper extends StatefulWidget {
  const OnboardingPageWrapper({super.key});

  @override
  State<OnboardingPageWrapper> createState() => _OnboardingPageWrapperState();
}

final class _OnboardingPageWrapperState extends State<OnboardingPageWrapper> {
  late final PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _completeOnboarding() {
    final bloc = context.read<OnboardingBloc>();
    bloc.add(const OnboardingCompleted());
    const LoginPageRoute().go(context);
  }

  void _onNext() {
    if (_currentIndex < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingPage(
      pageController: _pageController,
      currentIndex: _currentIndex,
      onPageChanged: (index) => setState(() => _currentIndex = index),
      onSkip: _completeOnboarding,
      onNext: _onNext,
    );
  }
}
