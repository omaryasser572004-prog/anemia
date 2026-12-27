import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class HomeQuickActions extends StatelessWidget {
  final VoidCallback onAddBloodRecord;
  final VoidCallback onOpticalScan;
  final VoidCallback onAddMedicine;
  final VoidCallback onScanReport;

  const HomeQuickActions({
    super.key,
    required this.onAddBloodRecord,
    required this.onOpticalScan,
    required this.onAddMedicine,
    required this.onScanReport,
  });

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: _buildActionBtn(
                context,
                icon: Icons.add_circle_outline_rounded,
                iconColor: colors.primary,
                label: tr.home.addBloodRecord,
                onTap: onAddBloodRecord,
              ),
            ),
            const Gap(12),
            Expanded(
              child: _buildActionBtn(
                context,
                icon: Icons.remove_red_eye_outlined,
                iconColor: const Color(0xFF6366F1),
                badgeText: 'AI',
                label: tr.home.opticalScan,
                onTap: onOpticalScan,
              ),
            ),
          ],
        ),
        const Gap(12),
        Row(
          children: [
            Expanded(
              child: _buildActionBtn(
                context,
                icon: Icons.medication_outlined,
                iconColor: const Color(0xFF10B981),
                label: tr.home.addMedicine,
                onTap: onAddMedicine,
              ),
            ),
            const Gap(12),
            Expanded(
              child: _buildActionBtn(
                context,
                icon: Icons.document_scanner_outlined,
                iconColor: const Color(0xFFF59E0B),
                label: tr.home.scanLabTest,
                onTap: onScanReport,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionBtn(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    String? badgeText,
    required String label,
    required VoidCallback onTap,
  }) {
    final colors = context.colors;

    return AnemiaCard(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: iconColor, size: 22),
                ),
                const Gap(8),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.labelSmallTextStyle.copyWith(
                    fontSize: 12,
                    height: 1.25,
                    fontWeight: FontWeight.w600,
                    color: colors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          if (badgeText != null)
            Positioned(
              top: -4,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 6,
                  vertical: 1.5,
                ),
                decoration: BoxDecoration(
                  color: iconColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  badgeText,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

