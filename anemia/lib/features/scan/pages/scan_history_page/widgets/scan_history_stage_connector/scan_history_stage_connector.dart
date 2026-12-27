import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class ScanHistoryStageConnector extends StatelessWidget {
  final bool isCompleted;

  const ScanHistoryStageConnector({super.key, required this.isCompleted});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 32, top: 4, bottom: 4),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 22,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: isCompleted
                    ? [colors.success, colors.success.withValues(alpha: 0.5)]
                    : [
                        colors.borderLight,
                        colors.borderLight.withValues(alpha: 0.4),
                      ],
              ),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}
