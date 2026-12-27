import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import 'widgets/widgets.dart';

final class AddBloodRecordPage extends StatelessWidget {
  final TextEditingController hemoglobinController;
  final TextEditingController rbcController;
  final TextEditingController mcvController;
  final TextEditingController hctController;
  final TextEditingController mchController;
  final TextEditingController mchcController;
  final TextEditingController rdwController;
  final TextEditingController ferritinController;
  final TextEditingController b12Controller;
  final TextEditingController plateletsController;
  final TextEditingController wbcController;
  final TextEditingController neutrophilsController;
  final TextEditingController lymphocytesController;
  final TextEditingController monocytesController;
  final TextEditingController eosinophilsController;
  final TextEditingController basophilsController;
  final TextEditingController notesController;
  final DateTime selectedDate;
  final VoidCallback onPickDate;
  final VoidCallback onScanOcr;
  final VoidCallback onSave;
  final bool isLoading;
  final bool isScanning;
  final GlobalKey<FormState> formKey;

  const AddBloodRecordPage({
    super.key,
    required this.hemoglobinController,
    required this.rbcController,
    required this.mcvController,
    required this.hctController,
    required this.mchController,
    required this.mchcController,
    required this.rdwController,
    required this.ferritinController,
    required this.b12Controller,
    required this.plateletsController,
    required this.wbcController,
    required this.neutrophilsController,
    required this.lymphocytesController,
    required this.monocytesController,
    required this.eosinophilsController,
    required this.basophilsController,
    required this.notesController,
    required this.selectedDate,
    required this.onPickDate,
    required this.onScanOcr,
    required this.onSave,
    required this.isLoading,
    required this.isScanning,
    required this.formKey,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Scaffold(
      backgroundColor: colors.backgroundPrimary,
      appBar: AnemiaAppBar(title: tr.blood.addRecord),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AddBloodScanOcrCard(
                  isScanning: isScanning,
                  onScanOcr: onScanOcr,
                ),
                const Gap(20),
                AddBloodDateCard(
                  selectedDate: selectedDate,
                  onPickDate: onPickDate,
                ),
                const Gap(24),
                AddBloodTestValuesCard(
                  hemoglobinController: hemoglobinController,
                  rbcController: rbcController,
                  mcvController: mcvController,
                  hctController: hctController,
                  mchController: mchController,
                  mchcController: mchcController,
                  rdwController: rdwController,
                  ferritinController: ferritinController,
                  b12Controller: b12Controller,
                  plateletsController: plateletsController,
                  wbcController: wbcController,
                  neutrophilsController: neutrophilsController,
                  lymphocytesController: lymphocytesController,
                  monocytesController: monocytesController,
                  eosinophilsController: eosinophilsController,
                  basophilsController: basophilsController,
                ),
                const Gap(24),
                AddBloodNotesCard(notesController: notesController),
                const Gap(32),
                AnemiaPrimaryButton(
                  label: tr.shared.save,
                  isLoading: isLoading,
                  onPressed: onSave,
                ),
                const Gap(16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
