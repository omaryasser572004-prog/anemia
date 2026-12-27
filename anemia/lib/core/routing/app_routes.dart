import 'dart:async';
import 'package:anemia_core/anemia_core.dart';
import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:local_notification_service/local_notification_service.dart';
import 'package:ml_kit_service/ml_kit_service.dart';
import 'package:report_service/report_service.dart';

import '../blocs/blocs.dart';
import '../services/services.dart';
import '../../features/auth/auth.dart';
import '../../features/blood/blood.dart';
import '../../features/challenges/challenges.dart';
import '../../features/diet/diet.dart';
import '../../features/home/home.dart';
import '../../features/main_shell/main_shell.dart';
import '../../features/medicine/medicine.dart';
import '../../features/onboarding/onboarding.dart';
import '../../features/profile/profile.dart';
import '../../features/scan/scan.dart';

part 'app_routes.g.dart';

part '../../features/onboarding/pages/onboarding_page/onboarding_page_route.dart';
part '../../features/auth/pages/login_page/login_page_route.dart';
part '../../features/auth/pages/register_page/register_page_route.dart';
part '../../features/auth/pages/forgot_password_page/forgot_password_page_route.dart';
part '../../features/main_shell/pages/main_shell_page_route.dart';
part '../../features/home/pages/home_page/home_page_route.dart';
part '../../features/blood/pages/blood_list_page/blood_list_page_route.dart';
part '../../features/blood/pages/add_blood_record_page/add_blood_record_page_route.dart';
part '../../features/medicine/pages/medicine_list_page/medicine_list_page_route.dart';
part '../../features/medicine/pages/add_medicine_page/add_medicine_page_route.dart';
part '../../features/challenges/pages/challenges_page/challenges_page_route.dart';
part '../../features/diet/pages/diet_page/diet_page_route.dart';
part '../../features/profile/pages/profile_page/profile_page_route.dart';
part '../../features/profile/pages/edit_profile_page/edit_profile_page_route.dart';
part '../../features/scan/pages/scan_page/scan_page_route.dart';
part '../../features/scan/pages/scan_history_page/scan_history_page_route.dart';
part '../../features/scan/pages/optical_scan_page/optical_scan_page_route.dart';

abstract final class AppRoutes {
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  static const String main = '/';
  static const String home = '/home';
  static const String blood = '/blood';
  static const String addBloodRecord = '/blood/add';
  static const String medicine = '/medicine';
  static const String addMedicine = '/medicine/add';
  static const String challenges = '/challenges';
  static const String diet = '/diet';
  static const String profile = '/profile';
  static const String editProfile = '/profile/edit';
  static const String scan = '/scan';
  static const String scanHistory = '/scan/history';
  static const String opticalScan = '/scan/optical';
}
