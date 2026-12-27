import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import 'widgets/blood_record_card/blood_record_card.dart';

final class BloodListPage extends StatelessWidget {
  final List<BloodRecordEntity> records;
  final bool isLoading;
  final bool hasError;
  final String? errorMessage;
  final VoidCallback onRefresh;
  final VoidCallback onAddRecord;
  final VoidCallback onExportPdf;
  final void Function(BloodRecordEntity record) onDeleteRecord;

  const BloodListPage({
    super.key,
    this.records = const [],
    this.isLoading = false,
    this.hasError = false,
    this.errorMessage,
    required this.onRefresh,
    required this.onAddRecord,
    required this.onExportPdf,
    required this.onDeleteRecord,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Scaffold(
      backgroundColor: colors.backgroundPrimary,
      appBar: AnemiaAppBar(
        title: tr.blood.title,
        showBackButton: false,
        actions: [
          if (records.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.picture_as_pdf_outlined),
              tooltip: tr.blood.exportPdf,
              onPressed: onExportPdf,
            ),
          IconButton(
            icon: const Icon(Icons.add_rounded),
            tooltip: tr.blood.addRecord,
            onPressed: onAddRecord,
          ),
          const Gap(8),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => onRefresh(),
        color: colors.primary,
        child: isLoading && records.isEmpty
            ? const AnemiaLoadingIndicator()
            : hasError && records.isEmpty
            ? AnemiaErrorIndicator(
                message: errorMessage ?? tr.blood.noRecords,
                onRetry: onRefresh,
              )
            : records.isEmpty
            ? AnemiaEmptyState(
                icon: Icons.bloodtype_outlined,
                title: tr.blood.noRecords,
                actionLabel: tr.blood.addRecord,
                onAction: onAddRecord,
              )
            : ListView.separated(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                itemCount: records.length,
                separatorBuilder: (_, _) => const Gap(12),
                itemBuilder: (context, index) {
                  final record = records[index];
                  return BloodRecordCard(
                    record: record,
                    onDelete: () => onDeleteRecord(record),
                  );
                },
              ),
      ),
    );
  }
}
