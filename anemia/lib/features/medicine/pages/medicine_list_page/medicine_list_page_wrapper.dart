import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/blocs/blocs.dart';
import '../../../../core/routing/app_routes.dart';
import 'medicine_list_page.dart';

final class MedicineListPageWrapper extends StatelessWidget {
  const MedicineListPageWrapper({super.key});

  void _showDeleteConfirmationDialog(
    BuildContext context,
    MedicineEntity medicine,
    String userId,
  ) {
    final tr = context.tr;
    final colors = context.colors;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          tr.medicine.deleteConfirm,
          style: context.headlineSmallTextStyle,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(tr.shared.cancel, style: context.labelLargeTextStyle),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              try {
                await context.read<AppMedicinesCubit>().deleteMedicine(
                  id: medicine.id,
                  userId: userId,
                );
                if (context.mounted) {
                  AnemiaToast.showSuccess(context.tr.shared.success);
                }
              } catch (e) {
                if (context.mounted) {
                  AnemiaToast.showError(e.toString());
                }
              }
            },
            child: Text(
              tr.shared.delete,
              style: context.labelLargeTextStyle.copyWith(color: colors.error),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final medicines = context.select<AppMedicinesCubit, List<MedicineEntity>>(
      (cubit) => cubit.state.medicines,
    );
    final todayMedicines = context
        .select<AppMedicinesCubit, List<MedicineEntity>>(
          (cubit) => cubit.state.todayMedicines,
        );
    final isLoading = context.select<AppMedicinesCubit, bool>(
      (cubit) => cubit.state.status == AppMedicinesStatus.loading,
    );
    final hasError = context.select<AppMedicinesCubit, bool>(
      (cubit) => cubit.state.status == AppMedicinesStatus.failure,
    );
    final errorMessage = context.select<AppMedicinesCubit, String?>(
      (cubit) => cubit.state.errorMessage,
    );

    final currentUser = context.select<AppAuthenticationCubit, UserEntity?>((
      cubit,
    ) {
      final authState = cubit.state;
      return authState is AppAuthenticated ? authState.user : null;
    });
    final userId = currentUser?.id ?? '';

    return MedicineListPage(
      medicines: medicines,
      todayMedicines: todayMedicines,
      isLoading: isLoading,
      hasError: hasError,
      errorMessage: errorMessage,
      onRefresh: () {
        if (userId.isNotEmpty) {
          context.read<AppMedicinesCubit>().loadMedicines(
            userId: userId,
            silent: true,
          );
        }
      },
      onAddMedicine: () async {
        await const AddMedicinePageRoute().push<void>(context);
      },
      onToggleTaken: (medicine, isTaken) {
        context.read<AppMedicinesCubit>().toggleMedicineTaken(
          medicineId: medicine.id,
          isTaken: isTaken,
          userId: userId,
        );
      },
      onDeleteMedicine: (medicine) =>
          _showDeleteConfirmationDialog(context, medicine, userId),
    );
  }
}
