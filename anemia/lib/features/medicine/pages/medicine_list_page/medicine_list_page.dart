import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import 'widgets/widgets.dart';

final class MedicineListPage extends StatelessWidget {
  final List<MedicineEntity> medicines;
  final List<MedicineEntity> todayMedicines;
  final bool isLoading;
  final bool hasError;
  final String? errorMessage;
  final VoidCallback onRefresh;
  final VoidCallback onAddMedicine;
  final void Function(MedicineEntity medicine, bool isTaken) onToggleTaken;
  final void Function(MedicineEntity medicine) onDeleteMedicine;
  final bool showBackButton;

  const MedicineListPage({
    super.key,
    this.medicines = const [],
    this.todayMedicines = const [],
    this.isLoading = false,
    this.hasError = false,
    this.errorMessage,
    required this.onRefresh,
    required this.onAddMedicine,
    required this.onToggleTaken,
    required this.onDeleteMedicine,
    this.showBackButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Scaffold(
      backgroundColor: colors.backgroundPrimary,
      appBar: AnemiaAppBar(
        title: tr.medicine.title,
        showBackButton: showBackButton,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded),
            tooltip: tr.medicine.addMedicine,
            onPressed: onAddMedicine,
          ),
          const Gap(8),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => onRefresh(),
        color: colors.primary,
        child: isLoading && medicines.isEmpty
            ? const AnemiaLoadingIndicator()
            : hasError && medicines.isEmpty
            ? AnemiaErrorIndicator(
                message: errorMessage ?? tr.medicine.noMedicines,
                onRetry: onRefresh,
              )
            : medicines.isEmpty
            ? AnemiaEmptyState(
                icon: Icons.medication_outlined,
                title: tr.medicine.noMedicines,
                actionLabel: tr.medicine.addMedicine,
                onAction: onAddMedicine,
              )
            : ListView.builder(
                padding: const EdgeInsets.only(top: 8, bottom: 24),
                itemCount: medicines.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return MedicineAdherenceSummaryCard(
                      medicines: todayMedicines,
                    );
                  }
                  final medicine = medicines[index - 1];
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 6,
                    ),
                    child: MedicineCard(
                      medicine: medicine,
                      onToggleTaken: (isTaken) =>
                          onToggleTaken(medicine, isTaken),
                      onDelete: () => onDeleteMedicine(medicine),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
