import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import '../../../../utils/auth_validators.dart';

final class RegisterBodyMetricsRow extends StatelessWidget {
  final TextEditingController weightController;
  final TextEditingController heightController;
  final FocusNode? weightFocusNode;
  final FocusNode? heightFocusNode;
  final FocusNode? nextFocusNode;

  const RegisterBodyMetricsRow({
    super.key,
    required this.weightController,
    required this.heightController,
    this.weightFocusNode,
    this.heightFocusNode,
    this.nextFocusNode,
  });

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: AnemiaTextField(
            label: tr.auth.weightOptional,
            hintText: '70',
            controller: weightController,
            focusNode: weightFocusNode,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.next,
            prefixIcon: const Icon(Icons.monitor_weight_outlined),
            validator: (val) => AuthValidators.weight(context, val),
            onFieldSubmitted: (_) => heightFocusNode?.requestFocus(),
          ),
        ),
        const Gap(16),
        Expanded(
          child: AnemiaTextField(
            label: tr.auth.heightOptional,
            hintText: '170',
            controller: heightController,
            focusNode: heightFocusNode,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.next,
            prefixIcon: const Icon(Icons.height_rounded),
            validator: (val) => AuthValidators.height(context, val),
            onFieldSubmitted: (_) => nextFocusNode?.requestFocus(),
          ),
        ),
      ],
    );
  }
}
