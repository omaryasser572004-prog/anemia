import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class MedicineCard extends StatelessWidget {
  final MedicineEntity medicine;
  final void Function(bool isTaken) onToggleTaken;
  final VoidCallback onDelete;

  const MedicineCard({
    super.key,
    required this.medicine,
    required this.onToggleTaken,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    final isScheduledToday = medicine.isScheduledForToday;

    return AnemiaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.medication_rounded,
                  color: colors.primary,
                  size: 24,
                ),
              ),
              const Gap(14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      medicine.name,
                      style: context.headlineSmallTextStyle.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: colors.textPrimary,
                      ),
                    ),
                    const Gap(3),
                    Text(
                      medicine.dose,
                      style: context.bodyMediumTextStyle.copyWith(
                        fontSize: 13,
                        color: colors.textSecondary,
                      ),
                    ),
                    const Gap(6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2.5,
                          ),
                          decoration: BoxDecoration(
                            color: colors.backgroundSecondary,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.repeat_rounded,
                                size: 13,
                                color: colors.textMuted,
                              ),
                              const Gap(4),
                              Text(
                                _formatDays(context),
                                style: context.bodySmallTextStyle.copyWith(
                                  fontSize: 11,
                                  color: colors.textSecondary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (_isIronSupplement(medicine.name))
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2.5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.orange.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  '🍊',
                                  style: TextStyle(fontSize: 10),
                                ),
                                const Gap(4),
                                Text(
                                  tr.medicine.withVitaminC,
                                  style: context.bodySmallTextStyle.copyWith(
                                    fontSize: 11,
                                    color: Colors.deepOrange,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(
                  Icons.delete_outline_rounded,
                  color: colors.textMuted,
                  size: 20,
                ),
                tooltip: tr.shared.delete,
                onPressed: onDelete,
              ),
            ],
          ),
          const Gap(12),
          Divider(color: colors.borderLight),
          const Gap(8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.access_time_rounded,
                    size: 16,
                    color: colors.textMuted,
                  ),
                  const Gap(6),
                  Text(
                    context.formatTime12Hour(medicine.time),
                    style: context.labelMediumTextStyle.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: colors.textPrimary,
                    ),
                  ),
                  const Gap(10),
                  if (medicine.streakDays > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.amber.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Text('🔥', style: TextStyle(fontSize: 12)),
                          const Gap(4),
                          Text(
                            context.formatStreakDays(medicine.streakDays),
                            style: context.labelSmallTextStyle.copyWith(
                              fontWeight: FontWeight.w700,
                              color: Colors.amber,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              InkWell(
                onTap: () => onToggleTaken(!medicine.isTakenToday),
                borderRadius: BorderRadius.circular(20),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: medicine.isTakenToday
                        ? colors.success.withValues(alpha: 0.14)
                        : (isScheduledToday
                              ? colors.backgroundSecondary
                              : colors.backgroundSecondary.withValues(
                                  alpha: 0.5,
                                )),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: medicine.isTakenToday
                          ? colors.success
                          : (isScheduledToday
                                ? colors.borderDefault
                                : colors.borderLight),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        medicine.isTakenToday
                            ? Icons.check_circle_rounded
                            : (isScheduledToday
                                  ? Icons.radio_button_unchecked_rounded
                                  : Icons.event_outlined),
                        size: 16,
                        color: medicine.isTakenToday
                            ? colors.success
                            : colors.textMuted,
                      ),
                      const Gap(6),
                      Text(
                        medicine.isTakenToday
                            ? tr.medicine.taken
                            : (isScheduledToday
                                  ? tr.medicine.notTaken
                                  : tr.medicine.notScheduledToday),
                        style: context.labelMediumTextStyle.copyWith(
                          fontWeight: FontWeight.w700,
                          color: medicine.isTakenToday
                              ? colors.success
                              : (isScheduledToday
                                    ? colors.textSecondary
                                    : colors.textMuted),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (medicine.lastTakenAt != null) ...[
            const Gap(8),
            Row(
              children: [
                Icon(Icons.history_rounded, size: 14, color: colors.textMuted),
                const Gap(4),
                Text(
                  context.formatLastTaken(medicine.lastTakenAt!),
                  style: context.bodySmallTextStyle.copyWith(
                    fontSize: 11,
                    color: colors.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
          if (_isIronSupplement(medicine.name)) ...[
            const Gap(12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.amber.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.amber.withValues(alpha: 0.2)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('💡', style: TextStyle(fontSize: 12)),
                  const Gap(6),
                  Expanded(
                    child: Text(
                      tr.medicine.ironGuidanceTip,
                      style: context.bodySmallTextStyle.copyWith(
                        fontSize: 11,
                        color: colors.textSecondary,
                        height: 1.3,
                      ),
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

  String _formatDays(BuildContext context) {
    final tr = context.tr;
    if (medicine.daysList.length >= 7) {
      return tr.medicine.allDays;
    }
    final dayNames = {
      7: tr.shared.sunday,
      1: tr.shared.monday,
      2: tr.shared.tuesday,
      3: tr.shared.wednesday,
      4: tr.shared.thursday,
      5: tr.shared.friday,
      6: tr.shared.saturday,
    };
    final names = medicine.daysList.map((d) => dayNames[d] ?? '$d').toList();
    return names.join(tr.shared.commaSeparator);
  }

  bool _isIronSupplement(String name) {
    final lower = name.toLowerCase();
    return lower.contains('حديد') ||
        lower.contains('iron') ||
        lower.contains('ferr') ||
        lower.contains('فيرو') ||
        lower.contains('هيما') ||
        lower.contains('hema');
  }
}
