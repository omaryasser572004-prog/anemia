import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

import 'widgets/widgets.dart';

final class EditProfilePage extends StatelessWidget {
  final String? photoUrl;
  final VoidCallback onChangePhoto;
  final TextEditingController nameController;
  final TextEditingController ageController;
  final TextEditingController weightController;
  final TextEditingController heightController;
  final String selectedGender;
  final ValueChanged<String> onGenderChanged;
  final List<String> selectedAllergies;
  final ValueChanged<String> onToggleAllergy;
  final bool isSaving;
  final VoidCallback onSave;

  const EditProfilePage({
    super.key,
    required this.photoUrl,
    required this.onChangePhoto,
    required this.nameController,
    required this.ageController,
    required this.weightController,
    required this.heightController,
    required this.selectedGender,
    required this.onGenderChanged,
    required this.selectedAllergies,
    required this.onToggleAllergy,
    required this.isSaving,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return Scaffold(
      backgroundColor: colors.backgroundPrimary,
      appBar: AnemiaAppBar(title: tr.profile.editProfile),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              EditProfileAvatarCard(
                photoUrl: photoUrl,
                onChangePhoto: onChangePhoto,
              ),
              const Gap(16),
              EditProfilePersonalInfoCard(
                nameController: nameController,
                ageController: ageController,
                selectedGender: selectedGender,
                onGenderChanged: onGenderChanged,
              ),
              const Gap(16),
              EditProfileHealthMetricsCard(
                weightController: weightController,
                heightController: heightController,
              ),
              const Gap(16),
              EditProfileAllergiesCard(
                selectedAllergies: selectedAllergies,
                onToggleAllergy: onToggleAllergy,
              ),
              const Gap(24),
              AnemiaPrimaryButton(
                label: tr.shared.save,
                isLoading: isSaving,
                onPressed: onSave,
              ),
              const Gap(24),
            ],
          ),
        ),
      ),
    );
  }
}
