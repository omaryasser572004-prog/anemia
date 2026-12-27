part of '../anemia_ui.dart';

class AnemiaEmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  const AnemiaEmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 48,
                color: colors.primary.withValues(alpha: 0.8),
              ),
            ),
            const Gap(16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: context.headlineSmallTextStyle.copyWith(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
            if (subtitle != null) ...[
              const Gap(8),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: context.bodyMediumTextStyle.copyWith(
                  color: colors.textMuted,
                ),
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const Gap(24),
              AnemiaPrimaryButton(
                label: actionLabel!,
                onPressed: onAction,
                width: 180,
                height: 44,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
