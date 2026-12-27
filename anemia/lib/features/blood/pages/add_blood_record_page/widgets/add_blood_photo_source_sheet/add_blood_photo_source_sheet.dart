import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

final class AddBloodPhotoSourceSheet extends StatelessWidget {
  final ValueChanged<ImageSource> onSelectSource;

  const AddBloodPhotoSourceSheet({super.key, required this.onSelectSource});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: colors.borderDefault,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const Gap(16),
            Text(
              tr.blood.scanWithOcr,
              style: context.headlineSmallTextStyle.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Gap(16),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.camera_alt_outlined, color: colors.primary),
              ),
              title: Text(
                tr.blood.takePhotoCamera,
                style: context.bodyMediumTextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () => onSelectSource(ImageSource.camera),
            ),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.photo_library_outlined,
                  color: colors.primary,
                ),
              ),
              title: Text(
                tr.blood.chooseFromGallery,
                style: context.bodyMediumTextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () => onSelectSource(ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
  }
}
