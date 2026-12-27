import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import 'widgets/widgets.dart';

final class OnboardingPage extends StatelessWidget {
  final PageController pageController;
  final int currentIndex;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onSkip;
  final VoidCallback onNext;

  const OnboardingPage({
    super.key,
    required this.pageController,
    required this.currentIndex,
    required this.onPageChanged,
    required this.onSkip,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    final slides = [
      (
        title: tr.onboarding.title1,
        subtitle: tr.onboarding.subtitle1,
        icon: Icons.bloodtype_rounded,
      ),
      (
        title: tr.onboarding.title2,
        subtitle: tr.onboarding.subtitle2,
        icon: Icons.medication_liquid_rounded,
      ),
      (
        title: tr.onboarding.title3,
        subtitle: tr.onboarding.subtitle3,
        icon: Icons.restaurant_rounded,
      ),
    ];

    final isLast = currentIndex == slides.length - 1;

    return Scaffold(
      backgroundColor: colors.backgroundPrimary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: TextButton(
                  onPressed: onSkip,
                  child: Text(
                    tr.shared.close,
                    style: context.labelMediumTextStyle.copyWith(
                      color: colors.textMuted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: pageController,
                  itemCount: slides.length,
                  onPageChanged: onPageChanged,
                  itemBuilder: (context, index) {
                    final slide = slides[index];
                    return OnboardingSlideCard(
                      icon: slide.icon,
                      title: slide.title,
                      subtitle: slide.subtitle,
                    );
                  },
                ),
              ),
              OnboardingIndicators(
                count: slides.length,
                currentIndex: currentIndex,
              ),
              const Gap(32),
              AnemiaPrimaryButton(
                label: isLast ? tr.shared.getStarted : tr.shared.continueText,
                onPressed: onNext,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
