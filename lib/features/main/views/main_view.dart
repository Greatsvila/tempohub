import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tempohub/features/sessions/views/session_view.dart';
import 'package:tempohub/features/history/views/history_view.dart';
import 'package:tempohub/features/dashboard/views/dashboard_view.dart';
import 'package:tempohub/features/settings/views/settings_view.dart';
import 'package:tempohub/features/history/controllers/history_controller.dart';
import 'package:tempohub/features/dashboard/controllers/dashboard_controller.dart';

class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: const [
          SessionView(),
          HistoryView(),
          DashboardView(),
          SettingsView(),
        ],
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Hoje',
          ),

          NavigationDestination(icon: Icon(Icons.history), label: 'Histórico'),

          NavigationDestination(
            icon: Icon(Icons.bar_chart),
            label: 'Dashboard',
          ),

          NavigationDestination(
            icon: Icon(Icons.settings),
            label: 'Configurações',
          ),
        ],

        onDestinationSelected: (index) async {
          if (index == currentIndex) {
            return;
          }

          final dashboardController = context.read<DashboardController>();

          final historyController = context.read<HistoryController>();

          setState(() {
            currentIndex = index;
          });

          if (index == 2) {
            dashboardController.resetFilters();

            await dashboardController.loadDashboard();
          }

          if (index == 1) {
            await historyController.loadSessions();
          }
        },
      ),
    );
  }
}
