import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/blocs/blocs.dart';
import '../../../../core/routing/app_routes.dart';
import 'profile_page.dart';

final class ProfilePageWrapper extends StatelessWidget {
  const ProfilePageWrapper({super.key});

  void _showLogoutDialog(BuildContext context) {
    final tr = context.tr;
    final colors = context.colors;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          tr.auth.logoutConfirmTitle,
          style: context.headlineSmallTextStyle,
        ),
        content: Text(
          tr.auth.logoutConfirmMessage,
          style: context.bodyMediumTextStyle,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(tr.shared.cancel, style: context.labelLargeTextStyle),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              final authCubit = context.read<AppAuthenticationCubit>();
              await authCubit.logout();
              if (!context.mounted) return;
              const LoginPageRoute().go(context);
            },
            child: Text(
              tr.auth.logout,
              style: context.labelLargeTextStyle.copyWith(color: colors.error),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = context.select<AppAuthenticationCubit, UserEntity?>((
      cubit,
    ) {
      final state = cubit.state;
      return state is AppAuthenticated ? state.user : null;
    });

    final isDark = context.select<AppBrightnessCubit, bool>(
      (cubit) => cubit.state == Brightness.dark,
    );
    final currentLocale = context.select<AppLocaleCubit, String>(
      (cubit) => cubit.state.languageCode,
    );

    return ProfilePage(
      user: currentUser,
      isDark: isDark,
      currentLocale: currentLocale,
      onBrightnessChanged: (_) =>
          context.read<AppBrightnessCubit>().toggleBrightness(),
      onToggleLocale: () => context.read<AppLocaleCubit>().toggleLocale(),
      onEditProfile: () => const EditProfilePageRoute().push<void>(context),
      onLogout: () => _showLogoutDialog(context),
    );
  }
}
