import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class HomeSymptomCard extends StatefulWidget {
  final SymptomRecordEntity? todaySymptom;
  final void Function(String emoji, String label) onSymptomSelected;

  const HomeSymptomCard({
    super.key,
    required this.todaySymptom,
    required this.onSymptomSelected,
  });

  @override
  State<HomeSymptomCard> createState() => _HomeSymptomCardState();
}

final class _HomeSymptomCardState extends State<HomeSymptomCard> {
  bool _isEditing = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;
    final symptom = widget.todaySymptom;

    final symptoms = [
      (emoji: '😊', label: tr.home.feelingGreat),
      (emoji: '🙂', label: tr.home.feelingGood),
      (emoji: '🥱', label: tr.home.feelingTired),
      (emoji: '💫', label: tr.home.feelingDizzy),
    ];

    return AnemiaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.mood_rounded, color: colors.primary, size: 20),
              const Gap(8),
              Text(
                tr.home.howAreYouFeeling,
                style: context.labelLargeTextStyle.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
              ),
              const Spacer(),
              if (symptom != null && _isEditing)
                GestureDetector(
                  onTap: () => setState(() => _isEditing = false),
                  child: Text(
                    tr.shared.cancel,
                    style: context.labelSmallTextStyle.copyWith(
                      color: colors.textMuted,
                    ),
                  ),
                ),
            ],
          ),
          const Gap(16),
          if (symptom != null && !_isEditing)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                color: colors.success.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Text(symptom.emoji, style: const TextStyle(fontSize: 22)),
                  const Gap(8),
                  Expanded(
                    child: Text(
                      '${tr.home.symptomLogged} (${symptom.label})',
                      style: context.labelMediumTextStyle.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: colors.success,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => setState(() => _isEditing = true),
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.edit_outlined,
                            size: 16,
                            color: colors.primary,
                          ),
                          const Gap(4),
                          Text(
                            tr.shared.edit,
                            style: context.labelSmallTextStyle.copyWith(
                              fontWeight: FontWeight.w600,
                              color: colors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: symptoms.map((s) {
                return InkWell(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    widget.onSymptomSelected(s.emoji, s.label);
                    setState(() => _isEditing = false);
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),
                    child: Column(
                      children: [
                        Text(s.emoji, style: const TextStyle(fontSize: 32)),
                        const Gap(6),
                        Text(
                          s.label,
                          style: context.labelMediumTextStyle.copyWith(
                            fontWeight: FontWeight.w600,
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}
