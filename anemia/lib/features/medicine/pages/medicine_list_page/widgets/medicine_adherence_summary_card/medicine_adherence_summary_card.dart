import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class MedicineAdherenceSummaryCard extends StatelessWidget {
  final List<MedicineEntity> medicines;

  const MedicineAdherenceSummaryCard({super.key, required this.medicines});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    final todayWeekday = DateTime.now().weekday;
    final todayMeds = medicines
        .where((m) => m.daysList.contains(todayWeekday))
        .toList();

    final total = todayMeds.length;
    final taken = todayMeds.where((m) => m.isTakenToday).length;
    final hasNoDosesToday = total == 0;
    final isCompleted = hasNoDosesToday || (total > 0 && taken == total);
    final progress = hasNoDosesToday
        ? 1.0
        : (total > 0 ? (taken / total) : 0.0);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isCompleted
            ? colors.success.withValues(alpha: 0.1)
            : colors.backgroundSecondary,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isCompleted
              ? colors.success.withValues(alpha: 0.3)
              : colors.borderLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: (isCompleted ? colors.success : colors.primary)
                      .withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  hasNoDosesToday
                      ? Icons.event_available_rounded
                      : (isCompleted
                            ? Icons.check_circle_rounded
                            : Icons.calendar_today_rounded),
                  size: 20,
                  color: isCompleted ? colors.success : colors.primary,
                ),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hasNoDosesToday
                          ? tr.medicine.todayDosesTracking
                          : (isCompleted
                                ? tr.medicine.dosesCompletedToday
                                : tr.medicine.todayDosesTracking),
                      style: context.headlineSmallTextStyle.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: colors.textPrimary,
                      ),
                    ),
                    const Gap(2),
                    Text(
                      hasNoDosesToday
                          ? tr.medicine.noDosesToday
                          : context.formatDosesProgress(taken, total),
                      style: context.bodySmallTextStyle.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${(progress * 100).toInt()}%',
                style: context.headlineSmallTextStyle.copyWith(
                  fontWeight: FontWeight.w800,
                  color: isCompleted ? colors.success : colors.primary,
                ),
              ),
            ],
          ),
          const Gap(12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: colors.borderLight,
              valueColor: AlwaysStoppedAnimation<Color>(
                isCompleted ? colors.success : colors.primary,
              ),
            ),
          ),
          const Gap(12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: colors.backgroundSecondary.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('💡', style: TextStyle(fontSize: 13)),
                const Gap(8),
                Expanded(
                  child: Text(
                    tr.medicine.ironAbsorptionTip,
                    textAlign: TextAlign.start,
                    style: context.bodySmallTextStyle.copyWith(
                      fontSize: 11.5,
                      color: colors.textMuted,
                      height: 1.3,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
