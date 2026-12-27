import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import '../../../../utils/auth_validators.dart';

final class RegisterAgeGenderRow extends StatelessWidget {
  final TextEditingController ageController;
  final FocusNode? ageFocusNode;
  final FocusNode? nextFocusNode;
  final TextInputAction textInputAction;
  final String selectedGender;
  final ValueChanged<String> onGenderChanged;

  const RegisterAgeGenderRow({
    super.key,
    required this.ageController,
    this.ageFocusNode,
    this.nextFocusNode,
    this.textInputAction = TextInputAction.next,
    required this.selectedGender,
    required this.onGenderChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Row(
      children: [
        Expanded(
          flex: 2,
          child: AnemiaTextField(
            label: tr.auth.age,
            hintText: tr.auth.ageHint,
            controller: ageController,
            focusNode: ageFocusNode,
            keyboardType: TextInputType.number,
            textInputAction: textInputAction,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(3),
            ],
            prefixIcon: const Icon(Icons.cake_outlined),
            validator: (val) => AuthValidators.age(context, val),
            onFieldSubmitted: (_) => nextFocusNode?.requestFocus(),
          ),
        ),
        const Gap(16),
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tr.auth.gender,
                style: context.labelLargeTextStyle.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const Gap(6),
              Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: colors.backgroundSecondary,
                  borderRadius: context.mediumBorderRadius,
                  border: Border.all(color: colors.borderDefault),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedGender,
                    isExpanded: true,
                    icon: const Icon(Icons.keyboard_arrow_down_rounded),
                    items: [
                      DropdownMenuItem(
                        value: 'male',
                        child: Text(
                          tr.auth.male,
                          style: context.bodyMediumTextStyle,
                        ),
                      ),
                      DropdownMenuItem(
                        value: 'female',
                        child: Text(
                          tr.auth.female,
                          style: context.bodyMediumTextStyle,
                        ),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) onGenderChanged(v);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
