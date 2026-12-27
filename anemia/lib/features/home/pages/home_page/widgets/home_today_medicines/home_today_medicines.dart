import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class HomeTodayMedicines extends StatelessWidget {
  final List<MedicineEntity> medicines;
  final void Function(String medicineId, bool isTaken) onMedicineToggled;
  final VoidCallback? onAddMedicine;

  const HomeTodayMedicines({
    super.key,
    required this.medicines,
    required this.onMedicineToggled,
    this.onAddMedicine,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;
    final meds = medicines;
    final allCompleted = meds.isNotEmpty && meds.every((m) => m.isTakenToday);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              tr.home.todayMedicines,
              style: context.headlineSmallTextStyle.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
            if (meds.isNotEmpty)
              Text(
                '${meds.where((m) => m.isTakenToday).length}/${meds.length}',
                style: context.labelMediumTextStyle.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: colors.primary,
                ),
              ),
          ],
        ),
        const Gap(12),
        if (allCompleted) ...[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: colors.success.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colors.success.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                const Icon(Icons.verified_rounded, color: Colors.green, size: 20),
                const Gap(10),
                Expanded(
                  child: Text(
                    tr.home.allDosesCompleted,
                    style: context.labelMediumTextStyle.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.success,
                      fontSize: 12.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Gap(10),
        ],
        if (meds.isEmpty)
          AnemiaCard(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                child: Column(
                  children: [
                    Text(
                      tr.medicine.noDosesToday,
                      style: context.bodyMediumTextStyle.copyWith(
                        fontSize: 13,
                        color: colors.textMuted,
                      ),
                    ),
                    if (onAddMedicine != null) ...[
                      const Gap(12),
                      OutlinedButton.icon(
                        onPressed: onAddMedicine,
                        icon: const Icon(Icons.add_rounded, size: 18),
                        label: Text(tr.home.addMedicine),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: colors.primary,
                          side: BorderSide(color: colors.primary.withValues(alpha: 0.4)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          )
        else
          ...meds.map((med) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AnemiaCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: colors.primary.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.medication_rounded,
                        size: 20,
                        color: colors.primary,
                      ),
                    ),
                    const Gap(14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  med.name,
                                  style: context.labelLargeTextStyle.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: colors.textPrimary,
                                  ),
                                ),
                              ),
                              if (med.streakDays > 0) ...[
                                const Gap(6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 1.5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF59E0B).withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    '🔥 ${tr.home.streakDays(count: med.streakDays)}',
                                    style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFFD97706),
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const Gap(2),
                          Text(
                            '${med.dose} • ${context.formatTime12Hour(med.time)}',
                            style: context.bodySmallTextStyle.copyWith(
                              color: colors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Checkbox(
                      value: med.isTakenToday,
                      activeColor: colors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      onChanged: (val) {
                        HapticFeedback.selectionClick();
                        onMedicineToggled(med.id, val ?? false);
                      },
                    ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }
}
