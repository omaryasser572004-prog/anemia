import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/utils/profile_image_helper.dart';

final class EditProfileAvatarCard extends StatelessWidget {
  final String? photoUrl;
  final VoidCallback onChangePhoto;

  const EditProfileAvatarCard({
    super.key,
    required this.photoUrl,
    required this.onChangePhoto,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;
    final imageProvider = getProfileImageProvider(photoUrl);

    return AnemiaCard(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      onTap: onChangePhoto,
      child: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 36,
                backgroundColor: colors.primary.withValues(alpha: 0.12),
                backgroundImage: imageProvider,
                child: imageProvider == null
                    ? Icon(
                        Icons.person_rounded,
                        size: 40,
                        color: colors.primary,
                      )
                    : null,
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: colors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: colors.backgroundPrimary,
                      width: 2,
                    ),
                  ),
                  child: const Icon(
                    Icons.camera_alt_rounded,
                    color: Colors.white,
                    size: 14,
                  ),
                ),
              ),
            ],
          ),
          const Gap(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr.profile.changePhoto,
                  style: context.labelLargeTextStyle.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: colors.textPrimary,
                  ),
                ),
                const Gap(4),
                Text(
                  tr.profile.changePhotoSubtitle,
                  style: context.bodySmallTextStyle.copyWith(
                    color: colors.textSecondary,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_left_rounded,
            color: colors.textSecondary.withValues(alpha: 0.5),
            size: 24,
          ),
        ],
      ),
    );
  }
}
