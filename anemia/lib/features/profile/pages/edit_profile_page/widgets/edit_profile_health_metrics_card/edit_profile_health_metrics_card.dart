import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class EditProfileHealthMetricsCard extends StatelessWidget {
  final TextEditingController weightController;
  final TextEditingController heightController;

  const EditProfileHealthMetricsCard({
    super.key,
    required this.weightController,
    required this.heightController,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return AnemiaCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            tr.profile.healthMetrics,
            style: context.headlineSmallTextStyle.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: colors.textPrimary,
            ),
          ),
          const Gap(16),
          AnemiaTextField(
            controller: weightController,
            label: tr.profile.weight,
            hintText: tr.profile.weightHint,
            prefixIcon: const Icon(Icons.monitor_weight_outlined),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.next,
          ),
          const Gap(16),
          AnemiaTextField(
            controller: heightController,
            label: tr.profile.height,
            hintText: tr.profile.heightHint,
            prefixIcon: const Icon(Icons.height_rounded),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.done,
          ),
        ],
      ),
    );
  }
}
