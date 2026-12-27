import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

final class DietAiPlanTab extends StatelessWidget {
  final String? aiPlan;
  final bool isGeneratingAi;
  final List<String> userAllergies;
  final VoidCallback onGenerateAiPlan;
  final VoidCallback onCopyAiPlan;
  final VoidCallback onShareAiPlan;

  const DietAiPlanTab({
    super.key,
    this.aiPlan,
    this.isGeneratingAi = false,
    this.userAllergies = const [],
    required this.onGenerateAiPlan,
    required this.onCopyAiPlan,
    required this.onShareAiPlan,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;
    final isArabic = LocaleSettings.currentLocale.languageCode == 'ar';

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (userAllergies.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFF10B981).withValues(alpha: 0.25),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.security_rounded,
                    color: Color(0xFF10B981),
                    size: 18,
                  ),
                  const Gap(8),
                  Expanded(
                    child: Text(
                      '${tr.diet.allergiesProtectedBanner}: ${userAllergies.map((k) {
                        final a = FoodAllergy.fromKey(k);
                        return a != null ? (isArabic ? a.displayNameAr : a.displayNameEn) : k;
                      }).join('، ')}',
                      style: context.bodySmallTextStyle.copyWith(
                        color: colors.textPrimary,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Gap(14),
          ],
          AnemiaCard(
            color: colors.primary.withValues(alpha: 0.05),
            borderColor: colors.primary.withValues(alpha: 0.2),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.auto_awesome_rounded,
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
                        tr.diet.generatePlan,
                        style: context.labelLargeTextStyle.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: colors.textPrimary,
                        ),
                      ),
                      const Gap(4),
                      Text(
                        tr.diet.planSubtitle,
                        style: context.bodySmallTextStyle.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Gap(16),
          AnemiaPrimaryButton(
            label: tr.diet.generatePlan,
            icon: const Icon(Icons.auto_awesome_rounded, color: Colors.white),
            isLoading: isGeneratingAi,
            onPressed: onGenerateAiPlan,
          ),
          const Gap(24),
          if (aiPlan case final plan? when plan.isNotEmpty) ...[
            AnemiaCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: colors.primary.withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.auto_awesome_rounded,
                          color: colors.primary,
                          size: 20,
                        ),
                      ),
                      const Gap(10),
                      Expanded(
                        child: Text(
                          tr.diet.yourAiPlanTitle,
                          style: context.headlineSmallTextStyle.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: colors.textPrimary,
                          ),
                        ),
                      ),
                      IconButton.filledTonal(
                        style: IconButton.styleFrom(
                          backgroundColor: colors.primary.withValues(
                            alpha: 0.1,
                          ),
                          foregroundColor: colors.primary,
                        ),
                        icon: const Icon(Icons.copy_rounded, size: 18),
                        tooltip: tr.diet.copyPlan,
                        onPressed: onCopyAiPlan,
                      ),
                      const Gap(6),
                      IconButton.filledTonal(
                        style: IconButton.styleFrom(
                          backgroundColor: colors.primary.withValues(
                            alpha: 0.1,
                          ),
                          foregroundColor: colors.primary,
                        ),
                        icon: const Icon(Icons.share_rounded, size: 18),
                        tooltip: tr.diet.sharePlan,
                        onPressed: onShareAiPlan,
                      ),
                    ],
                  ),
                  const Gap(14),
                  Divider(height: 1, thickness: 1, color: colors.borderLight),
                  const Gap(14),
                  MarkdownBody(
                    data: plan,
                    selectable: true,
                    styleSheet: MarkdownStyleSheet.fromTheme(Theme.of(context))
                        .copyWith(
                          p: context.bodyMediumTextStyle.copyWith(
                            height: 1.8,
                            color: colors.textPrimary,
                            fontSize: 14.5,
                          ),
                          h1: context.headlineSmallTextStyle.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: colors.textPrimary,
                            height: 1.5,
                          ),
                          h2: context.headlineSmallTextStyle.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: colors.textPrimary,
                            height: 1.5,
                          ),
                          h3: context.labelLargeTextStyle.copyWith(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: colors.primary,
                            height: 1.5,
                          ),
                          strong: context.bodyMediumTextStyle.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colors.textPrimary,
                          ),
                          listBullet: context.bodyMediumTextStyle.copyWith(
                            fontWeight: FontWeight.bold,
                            color: colors.primary,
                          ),
                          listIndent: 20,
                          blockSpacing: 12,
                          horizontalRuleDecoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color: colors.borderLight,
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                  ),
                ],
              ),
            ),
          ] else ...[
            AnemiaEmptyState(
              icon: Icons.restaurant_menu_rounded,
              title: tr.diet.generatePlan,
              subtitle: tr.diet.aiEmptyPrompt,
            ),
          ],
        ],
      ),
    );
  }
}
