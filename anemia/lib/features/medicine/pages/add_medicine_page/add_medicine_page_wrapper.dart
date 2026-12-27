import 'package:anemia_ui/anemia_ui.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/blocs/blocs.dart';
import 'add_medicine_page.dart';
import 'bloc/add_medicine_bloc.dart';

final class AddMedicinePageWrapper extends StatefulWidget {
  const AddMedicinePageWrapper({super.key});

  @override
  State<AddMedicinePageWrapper> createState() => _AddMedicinePageWrapperState();
}

final class _AddMedicinePageWrapperState extends State<AddMedicinePageWrapper> {
  final _nameController = TextEditingController();
  final _doseController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  TimeOfDay _selectedTime = const TimeOfDay(hour: 8, minute: 0);
  final List<int> _selectedDays = [1, 2, 3, 4, 5, 6, 7];

  @override
  void dispose() {
    _nameController.dispose();
    _doseController.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() => _selectedTime = picked);
    }
  }

  void _selectAllDays() {
    setState(() {
      _selectedDays
        ..clear()
        ..addAll([1, 2, 3, 4, 5, 6, 7]);
    });
  }

  void _toggleDay(int day) {
    setState(() {
      if (_selectedDays.contains(day)) {
        if (_selectedDays.length > 1) {
          _selectedDays.remove(day);
        }
      } else {
        _selectedDays.add(day);
      }
    });
  }

  void _saveMedicine() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final authState = context.read<AppAuthenticationCubit>().state;
    if (authState is! AppAuthenticated) return;
    final userId = authState.user.id;

    final timeStr =
        '${_selectedTime.hour.toString().padLeft(2, '0')}:${_selectedTime.minute.toString().padLeft(2, '0')}';
    final id = '${userId}_${DateTime.now().millisecondsSinceEpoch}';

    final medicine = MedicineEntity(
      id: id,
      userId: userId,
      name: _nameController.text.trim(),
      dose: _doseController.text.trim(),
      time: timeStr,
      daysList: _selectedDays,
    );

    final tr = context.tr;
    context.read<AddMedicineBloc>().add(
      AddMedicineSubmitted(
        medicine: medicine,
        notificationTitle: tr.medicine.reminderTitle(name: medicine.name),
        notificationBody: tr.medicine.reminderBody(dose: medicine.dose),
      ),
    );
  }

  void _onPresentationEvent(
    BuildContext context,
    AddMedicinePresentationEvent event,
  ) {
    switch (event) {
      case AddMedicineSavedPresentationEvent():
        // Refresh app medicines state
        final authState = context.read<AppAuthenticationCubit>().state;
        if (authState is AppAuthenticated) {
          context.read<AppMedicinesCubit>().loadMedicines(
            userId: authState.user.id,
          );
        }
        AnemiaToast.showSuccess(context.tr.medicine.addSuccess);
        context.pop();
      case AddMedicineErrorPresentationEvent(:final message):
        AnemiaToast.showError(message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSaving = context.select<AddMedicineBloc, bool>(
      (bloc) => bloc.state.status == AddMedicineStatus.saving,
    );

    return BlocPresentationListener<
      AddMedicineBloc,
      AddMedicinePresentationEvent
    >(
      listener: _onPresentationEvent,
      child: AddMedicinePage(
        nameController: _nameController,
        doseController: _doseController,
        selectedTime: _selectedTime,
        onPickTime: _pickTime,
        selectedDays: _selectedDays,
        onToggleDay: _toggleDay,
        onSelectAllDays: _selectAllDays,
        onSave: _saveMedicine,
        isLoading: isSaving,
        formKey: _formKey,
      ),
    );
  }
}
