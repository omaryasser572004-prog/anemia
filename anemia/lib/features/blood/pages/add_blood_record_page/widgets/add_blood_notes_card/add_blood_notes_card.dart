import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class AddBloodNotesCard extends StatelessWidget {
  final TextEditingController notesController;

  const AddBloodNotesCard({super.key, required this.notesController});

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;

    return AnemiaTextField(
      label: tr.blood.notes,
      hintText: tr.blood.notesHint,
      controller: notesController,
      maxLines: 3,
      textInputAction: TextInputAction.newline,
    );
  }
}
