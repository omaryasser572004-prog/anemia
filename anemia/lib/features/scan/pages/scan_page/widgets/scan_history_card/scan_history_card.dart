import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class ScanHistoryCard extends StatelessWidget {
  final VoidCallback onTap;

  const ScanHistoryCard({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return AnemiaCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.history_toggle_off_rounded,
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
                  tr.scan.scanHistory,
                  style: context.labelLargeTextStyle.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: colors.textPrimary,
                  ),
                ),
                const Gap(4),
                Text(
                  tr.scan.scanHistorySubtitle,
                  style: context.bodySmallTextStyle.copyWith(
                    color: colors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            context.isAr
                ? Icons.arrow_back_ios_rounded
                : Icons.arrow_forward_ios_rounded,
            size: 16,
            color: colors.textMuted,
          ),
        ],
      ),
    );
  }
}
