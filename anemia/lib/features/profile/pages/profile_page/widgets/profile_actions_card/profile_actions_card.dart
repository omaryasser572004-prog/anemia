import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class ProfileActionsCard extends StatelessWidget {
  final VoidCallback onLogout;

  const ProfileActionsCard({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    return AnemiaCard(
      padding: EdgeInsets.zero,
      child: ListTile(
        leading: Icon(Icons.logout_rounded, color: colors.error),
        title: Text(
          tr.auth.logout,
          style: context.labelLargeTextStyle.copyWith(color: colors.error),
        ),
        onTap: onLogout,
      ),
    );
  }
}
