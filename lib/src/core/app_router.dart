import 'package:go_router/go_router.dart';

import '../services/services.dart';
import '../viewmodels/viewmodels.dart';
import '../views/views.dart';
import 'core.dart';

GoRouter createRouter({required DailyRecordService service}) {
  final dashboardViewModel = DashboardViewModel(service: service);
  final registrationViewModel = RegistrationViewModel(service: service);
  final historyViewModel = HistoryViewModel(service: service);

  return GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                pageBuilder: (context, state) => NoTransitionPage(
                  child: DashboardScreen(
                    viewModel: dashboardViewModel..loadDashboard(),
                    onNavigateToRegister: () => context.go(AppRoutes.register),
                  ),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.register,
                pageBuilder: (context, state) => NoTransitionPage(
                  child: RegistrationScreen(
                    viewModel: registrationViewModel,
                    onSaved: () {
                      dashboardViewModel.loadDashboard();
                      historyViewModel.loadRecords();
                      context.go(AppRoutes.home);
                    },
                  ),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.history,
                pageBuilder: (context, state) => NoTransitionPage(
                  child: HistoryScreen(
                    viewModel: historyViewModel..loadRecords(),
                    onNavigateToRegister: () => context.go(AppRoutes.register),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => SettingsScreen(
          viewModel: registrationViewModel,
          onDataChanged: () {
            dashboardViewModel.loadDashboard();
            historyViewModel.loadRecords();
          },
        ),
      ),
    ],
  );
}
