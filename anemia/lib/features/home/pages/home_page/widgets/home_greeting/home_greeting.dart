import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class HomeGreeting extends StatelessWidget {
  final UserEntity? user;

  const HomeGreeting({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    final userName = user?.name?.trim();
    final greetingText = (userName != null && userName.isNotEmpty)
        ? tr.home.greetingUser(name: userName)
        : tr.home.greeting;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                greetingText,
                style: context.headlineMediumTextStyle.copyWith(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
              ),
              const Gap(4),
              Text(
                tr.home.welcomeBack,
                style: context.bodyMediumTextStyle.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
