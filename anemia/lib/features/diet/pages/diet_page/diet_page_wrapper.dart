import 'package:anemia_ui/anemia_ui.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/blocs/blocs.dart';
import '../../bloc/diet_bloc.dart';
import 'diet_page.dart';

final class DietPageWrapper extends StatefulWidget {
  const DietPageWrapper({super.key});

  @override
  State<DietPageWrapper> createState() => _DietPageWrapperState();
}

final class _DietPageWrapperState extends State<DietPageWrapper>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedCategory = 'all';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _loadFoods(String userId) {
    final bloc = context.read<DietBloc>();
    bloc.add(DietFoodsRequested(userId: userId));
  }

  void _copyAiPlan(String plan) {
    if (plan.isEmpty) return;
    Clipboard.setData(ClipboardData(text: plan));
    AnemiaToast.showSuccess(context.tr.diet.planCopied);
  }

  void _shareAiPlan(String plan) {
    if (plan.isEmpty) return;
    SharePlus.instance.share(
      ShareParams(text: plan, subject: context.tr.diet.yourAiPlanTitle),
    );
  }

  void _onPresentationEvent(BuildContext context, DietPresentationEvent event) {
    switch (event) {
      case DietAiPlanGeneratedPresentationEvent():
        AnemiaToast.showSuccess(context.tr.diet.planGeneratedSuccess);
      case DietErrorPresentationEvent(:final message):
        AnemiaToast.showError(message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final foods = context.select<DietBloc, List<DietItemEntity>>(
      (bloc) => bloc.state.foods,
    );
    final isLoadingFoods = context.select<DietBloc, bool>(
      (bloc) =>
          bloc.state.status == DietStatus.loading && bloc.state.foods.isEmpty,
    );
    final aiPlan = context.select<DietBloc, String?>(
      (bloc) => bloc.state.aiPlan,
    );
    final isGeneratingAi = context.select<DietBloc, bool>(
      (bloc) => bloc.state.isGeneratingAi,
    );

    final user = context.select<AppAuthenticationCubit, UserEntity?>((cubit) {
      final state = cubit.state;
      return state is AppAuthenticated ? state.user : null;
    });
    final userId = user?.id ?? '';

    return BlocPresentationListener<DietBloc, DietPresentationEvent>(
      listener: _onPresentationEvent,
      child: DietPage(
        foods: foods,
        isLoadingFoods: isLoadingFoods,
        aiPlan: aiPlan,
        isGeneratingAiPlan: isGeneratingAi,
        tabController: _tabController,
        selectedCategory: _selectedCategory,
        userAllergies: user?.foodAllergies ?? const [],
        onCategorySelected: (cat) => setState(() => _selectedCategory = cat),
        onRefresh: () => _loadFoods(userId),
        onGenerateAiPlan: () {
          if (userId.isNotEmpty) {
            final bloc = context.read<DietBloc>();
            bloc.add(DietAiPlanRequested(userId: userId, user: user));
          }
        },
        onCopyAiPlan: () => _copyAiPlan(aiPlan ?? ''),
        onShareAiPlan: () => _shareAiPlan(aiPlan ?? ''),
      ),
    );
  }
}
