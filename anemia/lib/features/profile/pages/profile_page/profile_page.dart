import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import 'widgets/widgets.dart';

final class ProfilePage extends StatelessWidget {
  final UserEntity? user;
  final VoidCallback onEditProfile;
  final VoidCallback onLogout;
  final bool isDark;
  final String currentLocale;
  final ValueChanged<bool> onBrightnessChanged;
  final VoidCallback onToggleLocale;

  const ProfilePage({
    super.key,
    required this.user,
    required this.onEditProfile,
    required this.onLogout,
    required this.isDark,
    required this.currentLocale,
    required this.onBrightnessChanged,
    required this.onToggleLocale,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Scaffold(
      backgroundColor: colors.backgroundPrimary,
      appBar: AnemiaAppBar(title: tr.profile.title),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ProfileHeader(user: user),
              const Gap(20),
              ProfileMetricsCard(user: user, onEditProfile: onEditProfile),
              const Gap(20),
              ProfileAllergiesCard(
                allergies: user?.foodAllergies ?? const [],
                onEdit: onEditProfile,
              ),
              const Gap(20),
              ProfileSettingsCard(
                isDark: isDark,
                currentLocale: currentLocale,
                onBrightnessChanged: onBrightnessChanged,
                onToggleLocale: onToggleLocale,
              ),
              const Gap(24),
              ProfileActionsCard(onLogout: onLogout),
            ],
          ),
        ),
      ),
    );
  }
}
