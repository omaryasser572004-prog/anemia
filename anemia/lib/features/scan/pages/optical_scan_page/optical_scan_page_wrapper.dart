import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/routing/app_routes.dart';
import 'bloc/bloc.dart';
import 'optical_scan_page.dart';
import 'widgets/widgets.dart';

final class OpticalScanPageWrapper extends StatelessWidget {
  const OpticalScanPageWrapper({super.key});

  static final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(BuildContext context, ImageSource source) async {
    try {
      final xFile = await _picker.pickImage(
        source: source,
        maxWidth: 1200,
        maxHeight: 1200,
        imageQuality: 88,
      );

      if (xFile != null && context.mounted) {
        context.read<OpticalScanBloc>().add(OpticalScanImagePicked(xFile.path));
      }
    } catch (_) {
      if (context.mounted) {
        final tr = context.tr;
        AnemiaToast.showError(tr.shared.errorOccurred);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentTarget = context
        .select<OpticalScanBloc, OpticalScreeningTarget>(
          (bloc) => bloc.state.currentTarget,
        );
    final imagePath = context.select<OpticalScanBloc, String?>(
      (bloc) => bloc.state.imagePath,
    );
    final isAnalyzing = context.select<OpticalScanBloc, bool>(
      (bloc) => bloc.state.isAnalyzing,
    );

    return BlocListener<OpticalScanBloc, OpticalScanState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) async {
        if (state.status == OpticalScanStatus.error) {
          final tr = context.tr;
          AnemiaToast.showError(state.errorMessage ?? tr.shared.errorOccurred);
        } else if (state.status == OpticalScanStatus.success &&
            state.result != null) {
          await showOpticalResultModal(
            context: context,
            result: state.result!,
            onConfirmWithBloodTest: () {
              if (context.mounted) {
                context.push(const AddBloodRecordPageRoute().location);
              }
            },
          );
        }
      },
      child: OpticalScanPage(
        currentTarget: currentTarget,
        imagePath: imagePath,
        isAnalyzing: isAnalyzing,
        onTargetChanged: (newTarget) {
          context.read<OpticalScanBloc>().add(
            OpticalScanTargetChanged(newTarget),
          );
        },
        onPickCamera: () => _pickImage(context, ImageSource.camera),
        onPickGallery: () => _pickImage(context, ImageSource.gallery),
        onRetake: () {
          context.read<OpticalScanBloc>().add(const OpticalScanImageCleared());
        },
        onAnalyze: () {
          context.read<OpticalScanBloc>().add(
            OpticalScanAnalyzeRequested(
              languageCode: LocaleSettings.currentLocale.languageCode,
            ),
          );
        },
      ),
    );
  }
}
