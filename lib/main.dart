import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tempohub/core/database/repositories/drift_activity_policy_repository.dart';
import 'package:tempohub/core/database/repositories/drift_pause_policy_repository.dart';
import 'package:tempohub/core/database/repositories/drift_session_repository.dart';
import 'package:tempohub/features/activity_policies/repositories/activity_policy_repository.dart';
import 'package:tempohub/features/main/views/main_view.dart';
import 'package:tempohub/features/pause_policies/repositories/pause_policy_repository.dart';
import 'package:tempohub/features/sessions/controllers/session_controller.dart';
import 'package:tempohub/core/database/app_database.dart';
import 'package:tempohub/core/database/repositories/drift_category_repository.dart';
import 'package:tempohub/features/categories/repositories/category_repository.dart';
import 'package:tempohub/features/sessions/repositories/session_repository.dart';
import 'package:tempohub/core/database/database_initializer.dart';
import 'package:tempohub/features/pauses/repositories/pause_repository.dart';
import 'package:tempohub/core/database/repositories/drift_pause_repository.dart';
import 'package:tempohub/features/pauses/controllers/pause_controller.dart';
import 'package:tempohub/features/history/controllers/history_controller.dart';
import 'package:tempohub/features/categories/controllers/category_controller.dart';
import 'package:tempohub/features/pause_policies/controllers/pause_policy_controller.dart';
import 'package:tempohub/core/notifications/notification_service.dart';
import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:tempohub/features/dashboard/controllers/dashboard_controller.dart';

//import 'package:tempohub/features/main/views/main_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AndroidAlarmManager.initialize();
  await NotificationService.initialize();
  await NotificationService.requestAllPermissionsOnce();

  final database = AppDatabase();

  final categoryRepository = DriftCategoryRepository(database);

  final activityPolicyRepository = DriftActivityPolicyRepository(database);

  final pausePolicyRepository = DriftPausePolicyRepository(database);

  final sessionRepository = DriftSessionRepository(database);

  final initializer = DatabaseInitializer(
    categoryRepository,
    activityPolicyRepository,
    pausePolicyRepository,
  );

  final pauseRepository = DriftPauseRepository(database);

  await initializer.initialize();

  runApp(
    MultiProvider(
      providers: [
        Provider<AppDatabase>.value(value: database),

        Provider<CategoryRepository>.value(value: categoryRepository),

        Provider<ActivityPolicyRepository>.value(
          value: activityPolicyRepository,
        ),

        Provider<PausePolicyRepository>.value(value: pausePolicyRepository),

        Provider<SessionRepository>.value(value: sessionRepository),

        Provider<PauseRepository>.value(value: pauseRepository),

        ChangeNotifierProvider(
          create: (_) =>
              PauseController(pauseRepository, pausePolicyRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => CategoryController(categoryRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => PausePolicyController(pausePolicyRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => SessionController(
            sessionRepository,
            categoryRepository,
            pausePolicyRepository,
          ),
        ),

        ChangeNotifierProvider(
          create: (_) => HistoryController(
            sessionRepository,
            categoryRepository,
            pauseRepository,
            pausePolicyRepository,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => DashboardController(
            sessionRepository,
            categoryRepository,
            pauseRepository,
            pausePolicyRepository,
          ),
        ),
      ],
      child: const TempoHubApp(),
    ),
  );
}

class TempoHubApp extends StatefulWidget {
  const TempoHubApp({super.key});

  @override
  State<TempoHubApp> createState() => _TempoHubAppState();
}

class _TempoHubAppState extends State<TempoHubApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadActiveState();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _loadActiveState();
    }
  }

  Future<void> _loadActiveState() async {
    if (!mounted) return;

    final sessionController = context.read<SessionController>();
    final pauseController = context.read<PauseController>();

    await sessionController.loadActiveSession();

    if (!mounted) return;

    final session = sessionController.activeSession;

    if (session == null) {
      pauseController.clear();
      return;
    }

    await pauseController.loadActivePause(session.id, sessionController);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TempoHub',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const MainView(),
    );
  }
}
