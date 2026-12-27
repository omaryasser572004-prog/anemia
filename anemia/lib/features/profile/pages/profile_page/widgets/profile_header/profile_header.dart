import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/utils/profile_image_helper.dart';

final class ProfileHeader extends StatelessWidget {
  final UserEntity? user;

  const ProfileHeader({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final imageProvider = getProfileImageProvider(user?.photoUrl);

    return Center(
      child: Column(
        children: [
          CircleAvatar(
            radius: 44,
            backgroundColor: colors.primary.withValues(alpha: 0.15),
            backgroundImage: imageProvider,
            child: imageProvider == null
                ? Icon(Icons.person, size: 48, color: colors.primary)
                : null,
          ),
          const Gap(14),
          Text(
            user?.name ?? context.tr.profile.defaultUser,
            style: context.headlineMediumTextStyle.copyWith(
              fontWeight: FontWeight.w700,
              color: colors.textPrimary,
            ),
          ),
          const Gap(4),
          Text(
            user?.email ?? '',
            style: context.labelMediumTextStyle.copyWith(
              fontSize: 13,
              color: colors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
