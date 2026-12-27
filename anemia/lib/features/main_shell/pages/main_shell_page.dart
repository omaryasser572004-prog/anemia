import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class MainShellPage extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTabSelected;
  final int pendingMedicinesCount;
  final List<Widget> tabs;
  final PopInvokedWithResultCallback<Object?>? onPopInvokedWithResult;
  final bool canPop;

  const MainShellPage({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
    this.pendingMedicinesCount = 0,
    required this.tabs,
    this.onPopInvokedWithResult,
    this.canPop = false,
  });

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;

    final navItems = [
      AnemiaBottomNavigationBarItem(
        icon: Icons.home_outlined,
        activeIcon: Icons.home_rounded,
        label: tr.home.title,
      ),
      AnemiaBottomNavigationBarItem(
        icon: Icons.bloodtype_outlined,
        activeIcon: Icons.bloodtype_rounded,
        label: tr.blood.title,
      ),
      AnemiaBottomNavigationBarItem(
        icon: Icons.medication_outlined,
        activeIcon: Icons.medication_rounded,
        label: tr.medicine.title,
        badgeCount: pendingMedicinesCount > 0 ? pendingMedicinesCount : null,
      ),
      AnemiaBottomNavigationBarItem(
        icon: Icons.restaurant_outlined,
        activeIcon: Icons.restaurant_rounded,
        label: tr.diet.title,
      ),
    ];

    return PopScope(
      canPop: canPop,
      onPopInvokedWithResult: onPopInvokedWithResult,
      child: Scaffold(
        body: IndexedStack(index: currentIndex, children: tabs),
        bottomNavigationBar: AnemiaBottomNavigationBar(
          currentIndex: currentIndex,
          onTap: onTabSelected,
          items: navItems,
        ),
      ),
    );
  }
}
