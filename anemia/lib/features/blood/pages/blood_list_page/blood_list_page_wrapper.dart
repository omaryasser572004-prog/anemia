import 'package:anemia_ui/anemia_ui.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/blocs/blocs.dart';
import '../../../../core/routing/app_routes.dart';
import '../../bloc/blood_bloc.dart';
import 'blood_list_page.dart';

final class BloodListPageWrapper extends StatelessWidget {
  const BloodListPageWrapper({super.key});

  void _onPresentationEvent(
    BuildContext context,
    BloodPresentationEvent event,
  ) {
    switch (event) {
      case BloodDeletedPresentationEvent():
        AnemiaToast.showSuccess(context.tr.shared.success);
      case BloodPdfExportedPresentationEvent():
        AnemiaToast.showSuccess(context.tr.blood.exportPdfSuccess);
      case BloodErrorPresentationEvent(:final message):
        AnemiaToast.showError(message);
    }
  }

  void _showDeleteConfirmationDialog(
    BuildContext context,
    BloodRecordEntity record,
    String userId,
  ) {
    final tr = context.tr;
    final colors = context.colors;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          tr.blood.deleteConfirm,
          style: context.headlineSmallTextStyle,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(tr.shared.cancel, style: context.labelLargeTextStyle),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              final bloc = context.read<BloodBloc>();
              bloc.add(BloodRecordDeleted(recordId: record.id, userId: userId));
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
    final records = context.select<BloodBloc, List<BloodRecordEntity>>(
      (bloc) => bloc.state.records,
    );
    final isLoading = context.select<BloodBloc, bool>(
      (bloc) => bloc.state.status == BloodStatus.loading,
    );
    final hasError = context.select<BloodBloc, bool>(
      (bloc) => bloc.state.status == BloodStatus.failure,
    );
    final errorMessage = context.select<BloodBloc, String?>(
      (bloc) => bloc.state.errorMessage,
    );

    final currentUser = context.select<AppAuthenticationCubit, UserEntity?>((
      cubit,
    ) {
      final authState = cubit.state;
      return authState is AppAuthenticated ? authState.user : null;
    });
    final userId = currentUser?.id ?? '';

    return BlocPresentationListener<BloodBloc, BloodPresentationEvent>(
      listener: _onPresentationEvent,
      child: BloodListPage(
        records: records,
        isLoading: isLoading,
        hasError: hasError,
        errorMessage: errorMessage,
        onRefresh: () {
          if (userId.isNotEmpty) {
            final bloc = context.read<BloodBloc>();
            bloc.add(BloodRecordsRequested(userId: userId));
          }
        },
        onAddRecord: () async {
          await const AddBloodRecordPageRoute().push<void>(context);
          if (context.mounted && userId.isNotEmpty) {
            final bloc = context.read<BloodBloc>();
            bloc.add(BloodRecordsRequested(userId: userId));
          }
        },
        onExportPdf: () {
          if (currentUser != null && records.isNotEmpty) {
            final bloc = context.read<BloodBloc>();
            bloc.add(BloodReportExported(user: currentUser, records: records));
          }
        },
        onDeleteRecord: (record) =>
            _showDeleteConfirmationDialog(context, record, userId),
      ),
    );
  }
}
