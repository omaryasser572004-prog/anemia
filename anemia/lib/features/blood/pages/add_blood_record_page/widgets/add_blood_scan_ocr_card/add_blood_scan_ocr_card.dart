import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class AddBloodScanOcrCard extends StatelessWidget {
  final bool isScanning;
  final VoidCallback onScanOcr;

  const AddBloodScanOcrCard({
    super.key,
    required this.isScanning,
    required this.onScanOcr,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return AnemiaCard(
      color: colors.primary.withValues(alpha: 0.05),
      borderColor: colors.primary.withValues(alpha: 0.22),
      onTap: isScanning ? null : onScanOcr,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.document_scanner_rounded,
              color: colors.primary,
              size: 24,
            ),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        tr.blood.scanWithOcr,
                        style: context.labelLargeTextStyle.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colors.primary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Gap(6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1.5,
                      ),
                      decoration: BoxDecoration(
                        color: colors.primary,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'AI',
                        style: context.labelSmallTextStyle.copyWith(
                          color: colors.backgroundSurface,
                          fontWeight: FontWeight.w800,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),
                const Gap(3),
                Text(
                  tr.blood.ocrSubtitle,
                  style: context.bodySmallTextStyle.copyWith(
                    color: colors.textSecondary,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          const Gap(8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: isScanning
                ? SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: colors.backgroundSurface,
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.camera_alt_rounded,
                        size: 14,
                        color: colors.backgroundSurface,
                      ),
                      const Gap(4),
                      Text(
                        context.t.blood.scanAction,
                        style: context.labelSmallTextStyle.copyWith(
                          color: colors.backgroundSurface,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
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
