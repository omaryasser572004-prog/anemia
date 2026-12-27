import 'package:anemia_ui/anemia_ui.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/blocs/blocs.dart';
import 'add_blood_record_page.dart';
import 'bloc/add_blood_record_bloc.dart';
import 'bloc/add_blood_record_event.dart';
import 'bloc/add_blood_record_state.dart';
import 'widgets/widgets.dart';

final class AddBloodRecordPageWrapper extends StatefulWidget {
  const AddBloodRecordPageWrapper({super.key});

  @override
  State<AddBloodRecordPageWrapper> createState() =>
      _AddBloodRecordPageWrapperState();
}

final class _AddBloodRecordPageWrapperState
    extends State<AddBloodRecordPageWrapper> {
  final _hemoglobinController = TextEditingController();
  final _rbcController = TextEditingController();
  final _mcvController = TextEditingController();
  final _hctController = TextEditingController();
  final _mchController = TextEditingController();
  final _mchcController = TextEditingController();
  final _rdwController = TextEditingController();
  final _ferritinController = TextEditingController();
  final _b12Controller = TextEditingController();
  final _plateletsController = TextEditingController();
  final _wbcController = TextEditingController();
  final _neutrophilsController = TextEditingController();
  final _lymphocytesController = TextEditingController();
  final _monocytesController = TextEditingController();
  final _eosinophilsController = TextEditingController();
  final _basophilsController = TextEditingController();
  final _notesController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  DateTime _selectedDate = DateTime.now();

  @override
  void dispose() {
    _hemoglobinController.dispose();
    _rbcController.dispose();
    _mcvController.dispose();
    _hctController.dispose();
    _mchController.dispose();
    _mchcController.dispose();
    _rdwController.dispose();
    _ferritinController.dispose();
    _b12Controller.dispose();
    _plateletsController.dispose();
    _wbcController.dispose();
    _neutrophilsController.dispose();
    _lymphocytesController.dispose();
    _monocytesController.dispose();
    _eosinophilsController.dispose();
    _basophilsController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _scanLabReport() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => AddBloodPhotoSourceSheet(
        onSelectSource: (selected) => Navigator.of(ctx).pop(selected),
      ),
    );

    if (source == null) return;

    final picker = ImagePicker();
    final image = await picker.pickImage(source: source);
    if (image == null) return;
    if (!mounted) return;

    final bloc = context.read<AddBloodRecordBloc>();
    bloc.add(AddBloodRecordScanRequested(imagePath: image.path));
  }

  void _saveRecord() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final authState = context.read<AppAuthenticationCubit>().state;
    if (authState is! AppAuthenticated) return;
    final userId = authState.user.id;

    final hb = context.parseNormalizedDouble(_hemoglobinController.text) ?? 0.0;
    if (hb > 0 && hb < 7.0) {
      final errorColor = context.colors.error;
      showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          icon: Icon(Icons.warning_rounded, color: errorColor, size: 36),
          title: Text(
            context.tr.blood.criticalAlert,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Text(
            '${context.tr.blood.criticalHbWarning}\n\n'
            '${context.tr.blood.criticalConfirmSave}',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(context.tr.blood.reviewAction),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: errorColor),
              onPressed: () {
                Navigator.of(ctx).pop();
                _dispatchSave(userId, hb);
              },
              child: Text(
                context.tr.blood.saveAndTrackAction,
                style: TextStyle(color: context.colors.textInverse),
              ),
            ),
          ],
        ),
      );
      return;
    }

    _dispatchSave(userId, hb);
  }

  void _dispatchSave(String userId, double hb) {
    final id = '${userId}_${DateTime.now().millisecondsSinceEpoch}';
    final record = BloodRecordEntity(
      id: id,
      userId: userId,
      date: _selectedDate,
      hemoglobin: hb,
      rbc: context.parseNormalizedDouble(_rbcController.text) ?? 0.0,
      mcv: context.parseNormalizedDouble(_mcvController.text) ?? 0.0,
      ferritin: context.parseNormalizedDouble(_ferritinController.text) ?? 0.0,
      b12: context.parseNormalizedDouble(_b12Controller.text) ?? 0.0,
      hct: context.parseNormalizedDouble(_hctController.text) ?? 0.0,
      mch: context.parseNormalizedDouble(_mchController.text) ?? 0.0,
      mchc: context.parseNormalizedDouble(_mchcController.text) ?? 0.0,
      rdw: context.parseNormalizedDouble(_rdwController.text) ?? 0.0,
      platelets: context.parseNormalizedDouble(_plateletsController.text) ?? 0.0,
      wbc: context.parseNormalizedDouble(_wbcController.text) ?? 0.0,
      neutrophils: context.parseNormalizedDouble(_neutrophilsController.text) ?? 0.0,
      lymphocytes: context.parseNormalizedDouble(_lymphocytesController.text) ?? 0.0,
      monocytes: context.parseNormalizedDouble(_monocytesController.text) ?? 0.0,
      eosinophils: context.parseNormalizedDouble(_eosinophilsController.text) ?? 0.0,
      basophils: context.parseNormalizedDouble(_basophilsController.text) ?? 0.0,
      notes: _notesController.text.trim().isEmpty
          ? null
          : _notesController.text.trim(),
    );

    final bloc = context.read<AddBloodRecordBloc>();
    bloc.add(AddBloodRecordSubmitted(record: record));
  }

  void _onPresentationEvent(
    BuildContext context,
    AddBloodRecordPresentationEvent event,
  ) {
    switch (event) {
      case AddBloodRecordScanCompletedPresentationEvent(
        :final metrics,
        :final reportDate,
      ):
        if (reportDate != null) {
          setState(() {
            _selectedDate = reportDate;
          });
        }
        if (metrics['hemoglobin'] != null) {
          _hemoglobinController.text = metrics['hemoglobin'].toString();
        }
        if (metrics['rbc'] != null) {
          _rbcController.text = metrics['rbc'].toString();
        }
        if (metrics['mcv'] != null) {
          _mcvController.text = metrics['mcv'].toString();
        }
        if (metrics['ferritin'] != null) {
          _ferritinController.text = metrics['ferritin'].toString();
        }
        if (metrics['b12'] != null) {
          _b12Controller.text = metrics['b12'].toString();
        }
        if (metrics['hct'] != null) {
          _hctController.text = metrics['hct'].toString();
        }
        if (metrics['mch'] != null) {
          _mchController.text = metrics['mch'].toString();
        }
        if (metrics['mchc'] != null) {
          _mchcController.text = metrics['mchc'].toString();
        }
        if (metrics['rdw'] != null) {
          _rdwController.text = metrics['rdw'].toString();
        }
        if (metrics['platelets'] != null) {
          _plateletsController.text = metrics['platelets'].toString();
        }
        if (metrics['wbc'] != null) {
          _wbcController.text = metrics['wbc'].toString();
        }
        if (metrics['neutrophils'] != null) {
          _neutrophilsController.text = metrics['neutrophils'].toString();
        }
        if (metrics['lymphocytes'] != null) {
          _lymphocytesController.text = metrics['lymphocytes'].toString();
        }
        if (metrics['monocytes'] != null) {
          _monocytesController.text = metrics['monocytes'].toString();
        }
        if (metrics['eosinophils'] != null) {
          _eosinophilsController.text = metrics['eosinophils'].toString();
        }
        if (metrics['basophils'] != null) {
          _basophilsController.text = metrics['basophils'].toString();
        }
        AnemiaToast.showSuccess(context.tr.blood.ocrSuccess);
      case AddBloodRecordScanFailedPresentationEvent():
        AnemiaToast.showError(context.tr.blood.ocrFailed);
      case AddBloodRecordSavedPresentationEvent():
        AnemiaToast.showSuccess(context.tr.blood.recordSavedSuccess);
        context.pop();
      case AddBloodRecordErrorPresentationEvent(:final message):
        AnemiaToast.showError(message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSaving = context.select<AddBloodRecordBloc, bool>(
      (bloc) => bloc.state.status == AddBloodRecordStatus.saving,
    );
    final isScanning = context.select<AddBloodRecordBloc, bool>(
      (bloc) => bloc.state.status == AddBloodRecordStatus.scanning,
    );

    return BlocPresentationListener<
      AddBloodRecordBloc,
      AddBloodRecordPresentationEvent
    >(
      listener: _onPresentationEvent,
      child: AddBloodRecordPage(
        hemoglobinController: _hemoglobinController,
        rbcController: _rbcController,
        mcvController: _mcvController,
        hctController: _hctController,
        mchController: _mchController,
        mchcController: _mchcController,
        rdwController: _rdwController,
        ferritinController: _ferritinController,
        b12Controller: _b12Controller,
        plateletsController: _plateletsController,
        wbcController: _wbcController,
        neutrophilsController: _neutrophilsController,
        lymphocytesController: _lymphocytesController,
        monocytesController: _monocytesController,
        eosinophilsController: _eosinophilsController,
        basophilsController: _basophilsController,
        notesController: _notesController,
        selectedDate: _selectedDate,
        onPickDate: _pickDate,
        onScanOcr: _scanLabReport,
        onSave: _saveRecord,
        isLoading: isSaving,
        isScanning: isScanning,
        formKey: _formKey,
      ),
    );
  }
}
