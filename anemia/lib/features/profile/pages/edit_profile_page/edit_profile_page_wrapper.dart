import 'dart:io';

import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../core/blocs/blocs.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../blood/pages/add_blood_record_page/widgets/add_blood_photo_source_sheet/add_blood_photo_source_sheet.dart';
import 'edit_profile_page.dart';

final class EditProfilePageWrapper extends StatefulWidget {
  const EditProfilePageWrapper({super.key});

  @override
  State<EditProfilePageWrapper> createState() => _EditProfilePageWrapperState();
}

final class _EditProfilePageWrapperState extends State<EditProfilePageWrapper> {
  late final TextEditingController _nameController;
  late final TextEditingController _ageController;
  late final TextEditingController _weightController;
  late final TextEditingController _heightController;
  late String _selectedGender;
  late List<String> _selectedAllergies;
  String? _selectedPhotoPath;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final authState = context.read<AppAuthenticationCubit>().state;
    final user = authState is AppAuthenticated ? authState.user : null;

    _nameController = TextEditingController(text: user?.name ?? '');
    _ageController = TextEditingController(text: user?.age?.toString() ?? '');
    _weightController = TextEditingController(
      text: user?.weight?.toString() ?? '',
    );
    _heightController = TextEditingController(
      text: user?.height?.toString() ?? '',
    );
    _selectedGender = user?.gender ?? 'male';
    _selectedPhotoPath = user?.photoUrl;
    _selectedAllergies = List<String>.from(user?.foodAllergies ?? const []);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  Future<void> _handleChangePhoto() async {
    final authState = context.read<AppAuthenticationCubit>().state;
    final userId = authState is AppAuthenticated ? authState.user.id : 'user';

    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: context.colors.backgroundPrimary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => AddBloodPhotoSourceSheet(
        onSelectSource: (selected) => Navigator.of(ctx).pop(selected),
      ),
    );

    if (source == null) return;

    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1024,
        maxHeight: 1024,
      );

      if (picked == null || !mounted) return;

      final appDir = await getApplicationDocumentsDirectory();
      final profileDir = Directory('${appDir.path}/profile_images');
      if (!profileDir.existsSync()) {
        await profileDir.create(recursive: true);
      }

      final targetPath =
          '${profileDir.path}/profile_${userId}_${DateTime.now().millisecondsSinceEpoch}.jpg';
      await File(picked.path).copy(targetPath);

      if (!mounted) return;
      setState(() {
        _selectedPhotoPath = targetPath;
      });
    } catch (e) {
      if (!mounted) return;
      AnemiaToast.showError(e.toString());
    }
  }

  Future<void> _handleSave() async {
    if (_isSaving) return;

    final name = _nameController.text.trim();
    final ageText = _ageController.text.trim();
    final weightText = _weightController.text.trim();
    final heightText = _heightController.text.trim();

    if (name.isNotEmpty && name.length < 2) {
      AnemiaToast.showError(context.tr.auth.nameTooShort);
      return;
    }

    final age = context.parseNormalizedInt(ageText);
    if (ageText.isNotEmpty && (age == null || age < 1 || age > 120)) {
      AnemiaToast.showError(context.tr.auth.ageInvalid);
      return;
    }

    final weight = context.parseNormalizedDouble(weightText);
    if (weightText.isNotEmpty &&
        (weight == null || weight <= 0 || weight > 400)) {
      AnemiaToast.showError(context.tr.shared.errorOccurred);
      return;
    }

    final height = context.parseNormalizedDouble(heightText);
    if (heightText.isNotEmpty &&
        (height == null || height <= 0 || height > 280)) {
      AnemiaToast.showError(context.tr.shared.errorOccurred);
      return;
    }

    setState(() => _isSaving = true);

    try {
      await context.read<AppAuthenticationCubit>().updateProfile(
        name: name.isNotEmpty ? name : null,
        age: age,
        gender: _selectedGender,
        weight: weight,
        height: height,
        photoUrl: _selectedPhotoPath,
        foodAllergies: _selectedAllergies,
      );

      if (!mounted) return;
      AnemiaToast.showSuccess(context.tr.profile.updateSuccess);
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      } else {
        const ProfilePageRoute().go(context);
      }
    } catch (e) {
      if (!mounted) return;
      AnemiaToast.showError(
        e.toString().isNotEmpty
            ? e.toString()
            : context.tr.profile.updateFailed,
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  void _handleToggleAllergy(String key) {
    setState(() {
      if (_selectedAllergies.contains(key)) {
        _selectedAllergies.remove(key);
      } else {
        _selectedAllergies.add(key);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return EditProfilePage(
      photoUrl: _selectedPhotoPath,
      onChangePhoto: _handleChangePhoto,
      nameController: _nameController,
      ageController: _ageController,
      weightController: _weightController,
      heightController: _heightController,
      selectedGender: _selectedGender,
      onGenderChanged: (gender) => setState(() => _selectedGender = gender),
      selectedAllergies: _selectedAllergies,
      onToggleAllergy: _handleToggleAllergy,
      isSaving: _isSaving,
      onSave: _handleSave,
    );
  }
}
