import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/blocs/blocs.dart';

final class AppBlocs {
  final AppAuthenticationCubit appAuthenticationCubit;
  final AppBrightnessCubit appBrightnessCubit;
  final AppLocaleCubit appLocaleCubit;
  final AppMedicinesCubit appMedicinesCubit;

  const AppBlocs({
    required this.appAuthenticationCubit,
    required this.appBrightnessCubit,
    required this.appLocaleCubit,
    required this.appMedicinesCubit,
  });

  List<BlocProvider<StateStreamableSource<Object?>>> toProviders() {
    return [
      BlocProvider<AppAuthenticationCubit>.value(value: appAuthenticationCubit),
      BlocProvider<AppBrightnessCubit>.value(value: appBrightnessCubit),
      BlocProvider<AppLocaleCubit>.value(value: appLocaleCubit),
      BlocProvider<AppMedicinesCubit>.value(value: appMedicinesCubit),
    ];
  }
}
