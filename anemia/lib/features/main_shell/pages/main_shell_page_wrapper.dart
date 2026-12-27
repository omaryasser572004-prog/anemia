import 'package:anemia_core/anemia_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_notification_service/local_notification_service.dart';
import 'package:report_service/report_service.dart';

import '../../../core/blocs/blocs.dart';
import '../../blood/bloc/blood_bloc.dart';
import '../../blood/pages/blood_list_page/blood_list_page_wrapper.dart';
import '../../diet/bloc/diet_bloc.dart';
import '../../diet/pages/diet_page/diet_page_wrapper.dart';
import '../../home/bloc/home_bloc.dart';
import '../../home/pages/home_page/home_page_wrapper.dart';
import '../../medicine/pages/medicine_list_page/medicine_list_page_wrapper.dart';
import 'main_shell_page.dart';

final class MainShellPageWrapper extends StatefulWidget {
  const MainShellPageWrapper({super.key});

  @override
  State<MainShellPageWrapper> createState() => _MainShellPageWrapperState();
}

final class _MainShellPageWrapperState extends State<MainShellPageWrapper> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final authState = context.read<AppAuthenticationCubit>().state;
      final userId = authState is AppAuthenticated ? authState.user.id : '';
      if (userId.isNotEmpty) {
        context.read<AppMedicinesCubit>().loadMedicines(userId: userId);
      }
      context.read<LocalNotificationService>().requestPermissions();
    });
  }

  static const _tabs = [
    HomePageWrapper(key: ValueKey('tab_home')),
    BloodListPageWrapper(key: ValueKey('tab_blood')),
    MedicineListPageWrapper(key: ValueKey('tab_medicine')),
    DietPageWrapper(key: ValueKey('tab_diet')),
  ];

  void _handleTabSelected(BuildContext context, int index, String userId) {
    if (userId.isNotEmpty) {
      if (index == 0 && _currentIndex != 0) {
        context.read<HomeBloc>().add(HomeDataRequested(userId: userId));
        context.read<AppMedicinesCubit>().loadMedicines(
          userId: userId,
          silent: true,
        );
      } else if (index == 1) {
        context.read<BloodBloc>().add(BloodRecordsRequested(userId: userId));
      } else if (index == 2) {
        context.read<AppMedicinesCubit>().loadMedicines(
          userId: userId,
          silent: true,
        );
      } else if (index == 3) {
        context.read<DietBloc>().add(DietFoodsRequested(userId: userId));
      }
    }
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AppAuthenticationCubit>().state;
    final userId = authState is AppAuthenticated ? authState.user.id : '';
    final medicinesState = context.watch<AppMedicinesCubit>().state;
    final pendingMedicinesCount = medicinesState.todayMedicines
        .where((m) => !m.isTakenToday)
        .length;

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => HomeBloc(
            bloodRepository: context.read<BloodRepository>(),
            medicineRepository: context.read<MedicineRepository>(),
            symptomRepository: context.read<SymptomRepository>(),
            cacheRepository: context.read<CacheRepository>(),
            challengeRepository: context.read<ChallengeRepository>(),
          )..add(HomeDataRequested(userId: userId)),
        ),
        BlocProvider(
          create: (context) => BloodBloc(
            bloodRepository: context.read<BloodRepository>(),
            reportService: context.read<ReportService>(),
          )..add(BloodRecordsRequested(userId: userId)),
        ),
        BlocProvider(
          create: (context) => DietBloc(
            dietRepository: context.read<DietRepository>(),
            bloodRepository: context.read<BloodRepository>(),
            cacheRepository: context.read<CacheRepository>(),
          )..add(DietFoodsRequested(userId: userId)),
        ),
      ],
      child: Builder(
        builder: (providerContext) {
          return MainShellPage(
            currentIndex: _currentIndex,
            onTabSelected: (index) =>
                _handleTabSelected(providerContext, index, userId),
            pendingMedicinesCount: pendingMedicinesCount,
            tabs: _tabs,
            canPop: _currentIndex == 0,
            onPopInvokedWithResult: (didPop, _) {
              if (didPop) return;
              if (_currentIndex != 0) {
                setState(() => _currentIndex = 0);
              }
            },
          );
        },
      ),
    );
  }
}
