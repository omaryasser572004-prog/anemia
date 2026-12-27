import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class ProfileSettingsCard extends StatelessWidget {
  final bool isDark;
  final String currentLocale;
  final ValueChanged<bool> onBrightnessChanged;
  final VoidCallback onToggleLocale;

  const ProfileSettingsCard({
    super.key,
    required this.isDark,
    required this.currentLocale,
    required this.onBrightnessChanged,
    required this.onToggleLocale,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return AnemiaCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.dark_mode_outlined, color: colors.primary),
            title: Text(
              tr.profile.darkMode,
              style: context.bodyMediumTextStyle,
            ),
            trailing: Switch(
              value: isDark,
              activeThumbColor: colors.primary,
              onChanged: onBrightnessChanged,
            ),
          ),
          Divider(color: colors.borderLight, height: 1),
          ListTile(
            leading: Icon(Icons.language_rounded, color: colors.primary),
            title: Text(
              tr.profile.language,
              style: context.bodyMediumTextStyle,
            ),
            trailing: TextButton(
              onPressed: onToggleLocale,
              child: Text(
                currentLocale == 'ar' ? tr.profile.english : tr.profile.arabic,
                style: context.labelLargeTextStyle.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
