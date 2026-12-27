import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class ProfileMetricsCard extends StatelessWidget {
  final UserEntity? user;
  final VoidCallback onEditProfile;

  const ProfileMetricsCard({
    super.key,
    required this.user,
    required this.onEditProfile,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    final weight = user?.weight;
    final height = user?.height;
    final age = user?.age;
    final gender = user?.gender;

    double? bmi;
    if (weight != null && height != null && height > 0) {
      final hMeters = height / 100;
      bmi = weight / (hMeters * hMeters);
    }

    return AnemiaCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                Icons.health_and_safety_outlined,
                color: colors.primary,
                size: 22,
              ),
              const Gap(8),
              Expanded(
                child: Text(
                  tr.profile.healthMetrics,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.headlineSmallTextStyle.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: colors.textPrimary,
                  ),
                ),
              ),
              const Gap(8),
              TextButton.icon(
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: onEditProfile,
                icon: Icon(
                  Icons.edit_outlined,
                  size: 15,
                  color: colors.primary,
                ),
                label: Text(
                  tr.shared.edit,
                  style: context.labelMediumTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: colors.primary,
                  ),
                ),
              ),
            ],
          ),
          const Gap(16),
          Row(
            children: [
              Expanded(
                child: _buildMetricTile(
                  context,
                  icon: Icons.monitor_weight_outlined,
                  label: tr.profile.weight,
                  value: weight != null ? '$weight' : '--',
                ),
              ),
              const Gap(12),
              Expanded(
                child: _buildMetricTile(
                  context,
                  icon: Icons.height_rounded,
                  label: tr.profile.height,
                  value: height != null ? '$height' : '--',
                ),
              ),
            ],
          ),
          const Gap(12),
          Row(
            children: [
              Expanded(
                child: _buildMetricTile(
                  context,
                  icon: Icons.cake_outlined,
                  label: tr.profile.age,
                  value: age != null ? '$age' : '--',
                ),
              ),
              const Gap(12),
              Expanded(
                child: _buildMetricTile(
                  context,
                  icon: Icons.person_outline_rounded,
                  label: tr.profile.gender,
                  value: () {
                    if (gender == null || gender.isEmpty) return '--';
                    final g = gender.toLowerCase();
                    if (g == 'male' || g == 'ذكر') return tr.profile.male;
                    if (g == 'female' || g == 'أنثى') return tr.profile.female;
                    return gender;
                  }(),
                ),
              ),
            ],
          ),
          if (bmi != null) ...[
            const Gap(16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: colors.primary.withValues(alpha: 0.2),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    tr.profile.bmi,
                    style: context.labelMediumTextStyle.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: colors.textPrimary,
                    ),
                  ),
                  Text(
                    tr.profile.bmiValue(value: bmi.toStringAsFixed(1)),
                    style: context.labelMediumTextStyle.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: colors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMetricTile(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: colors.backgroundSecondary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: colors.textMuted),
              const Gap(6),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.labelSmallTextStyle.copyWith(
                    color: colors.textMuted,
                  ),
                ),
              ),
            ],
          ),
          const Gap(4),
          Text(
            value,
            style: context.labelLargeTextStyle.copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
