import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/profile_image_helper.dart';
import 'widgets/widgets.dart';

final class HomePage extends StatelessWidget {
  final bool isLoading;
  final bool hasError;
  final String? errorMessage;
  final BloodRecordEntity? latestBloodRecord;
  final List<BloodRecordEntity> recentBloodRecords;
  final int completedStagesCount;
  final SymptomRecordEntity? todaySymptom;
  final ChallengeEntity? dailyChallenge;
  final List<MedicineEntity> todayMedicines;
  final UserEntity? currentUser;
  final VoidCallback onRefresh;
  final void Function(String emoji, String label) onSymptomSelected;
  final void Function(String medicineId, bool isTaken) onMedicineToggled;
  final void Function(String challengeId, bool isCompleted)
  onDailyChallengeToggled;
  final VoidCallback onAddBloodRecord;
  final VoidCallback onOpticalScan;
  final VoidCallback onAddMedicine;
  final VoidCallback onScanReport;
  final VoidCallback onScanHistory;
  final VoidCallback onProfilePressed;
  final VoidCallback onRewardsPressed;
  final VoidCallback onOpenDiet;

  const HomePage({
    super.key,
    this.isLoading = false,
    this.hasError = false,
    this.errorMessage,
    this.latestBloodRecord,
    this.recentBloodRecords = const [],
    this.completedStagesCount = 0,
    this.todaySymptom,
    this.dailyChallenge,
    this.todayMedicines = const [],
    required this.currentUser,
    required this.onRefresh,
    required this.onSymptomSelected,
    required this.onMedicineToggled,
    required this.onDailyChallengeToggled,
    required this.onAddBloodRecord,
    required this.onOpticalScan,
    required this.onAddMedicine,
    required this.onScanReport,
    required this.onScanHistory,
    required this.onProfilePressed,
    required this.onRewardsPressed,
    required this.onOpenDiet,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;
    final user = currentUser;

    return Scaffold(
      backgroundColor: colors.backgroundPrimary,
      appBar: AnemiaAppBar(
        title: tr.home.overview,
        showBackButton: false,
        actions: [
          IconButton(
            tooltip: tr.challenges.title,
            icon: Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: const Color(0xFFF59E0B).withValues(alpha: 0.12),
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFF59E0B).withValues(alpha: 0.25),
                  width: 1,
                ),
              ),
              child: const Icon(
                Icons.emoji_events_rounded,
                size: 20,
                color: Color(0xFFF59E0B),
              ),
            ),
            onPressed: onRewardsPressed,
          ),
          Builder(
            builder: (context) {
              final imageProvider = getProfileImageProvider(user?.photoUrl);
              return IconButton(
                icon: CircleAvatar(
                  radius: 16,
                  backgroundColor: colors.primary.withValues(alpha: 0.15),
                  backgroundImage: imageProvider,
                  child: imageProvider == null
                      ? Icon(Icons.person, size: 20, color: colors.primary)
                      : null,
                ),
                onPressed: onProfilePressed,
              );
            },
          ),
          const Gap(8),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => onRefresh(),
        color: colors.primary,
        child: isLoading
            ? const AnemiaLoadingIndicator()
            : hasError
            ? LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Center(
                      child: AnemiaErrorIndicator(
                        message: errorMessage ?? tr.shared.errorOccurred,
                        onRetry: onRefresh,
                      ),
                    ),
                  ),
                ),
              )
            : SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    HomeGreeting(user: user),
                    if (user?.foodAllergies.isNotEmpty == true) ...[
                      const Gap(14),
                      HomeAllergyAlertBanner(
                        user: user,
                        onTap: onProfilePressed,
                      ),
                    ],
                    const Gap(20),
                    HomeHbCard(
                      record: latestBloodRecord,
                      onAddBloodRecord: onAddBloodRecord,
                    ),
                    const Gap(20),
                    HomeHbChartCard(
                      records: recentBloodRecords,
                      onAddRecord: onAddBloodRecord,
                    ),
                    if (dailyChallenge != null) ...[
                      const Gap(20),
                      HomeDailyChallengeCard(
                        challenge: dailyChallenge,
                        onToggle: onDailyChallengeToggled,
                        onOpenChallenges: onRewardsPressed,
                      ),
                    ],
                    const Gap(20),
                    HomeScanHistoryCard(
                      onTap: onScanHistory,
                      completedStages: completedStagesCount,
                    ),
                    const Gap(20),
                    HomeSymptomCard(
                      todaySymptom: todaySymptom,
                      onSymptomSelected: onSymptomSelected,
                    ),
                    const Gap(20),
                    HomeQuickActions(
                      onAddBloodRecord: onAddBloodRecord,
                      onOpticalScan: onOpticalScan,
                      onAddMedicine: onAddMedicine,
                      onScanReport: onScanReport,
                    ),
                    const Gap(20),
                    HomeNutritionTipCard(onExploreDiet: onOpenDiet),
                    const Gap(20),
                    HomeTodayMedicines(
                      medicines: todayMedicines,
                      onMedicineToggled: onMedicineToggled,
                      onAddMedicine: onAddMedicine,
                    ),
                    const Gap(24),
                  ],
                ),
              ),
      ),
    );
  }
}
