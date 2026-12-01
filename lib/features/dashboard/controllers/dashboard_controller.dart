import 'package:flutter/material.dart';
import 'package:tempohub/features/dashboard/models/dashboard_period.dart';
import 'package:tempohub/features/sessions/models/session_model.dart';
import 'package:tempohub/features/sessions/repositories/session_repository.dart';
import 'package:tempohub/features/categories/repositories/category_repository.dart';
import 'package:tempohub/features/dashboard/models/dashboard_category_summary.dart';
import 'package:tempohub/features/pauses/repositories/pause_repository.dart';
import 'package:tempohub/features/categories/models/category_model.dart';
import 'package:tempohub/features/pause_policies/repositories/pause_policy_repository.dart';
import 'package:tempohub/features/dashboard/models/dashboard_pause_summary.dart';
import 'package:tempohub/features/pauses/models/pause_model.dart';

class DashboardController extends ChangeNotifier {
  final SessionRepository sessionRepository;
  final CategoryRepository categoryRepository;
  final PauseRepository pauseRepository;
  final PausePolicyRepository pausePolicyRepository;

  DashboardController(
    this.sessionRepository,
    this.categoryRepository,
    this.pauseRepository,
    this.pausePolicyRepository,
  );

  CategoryModel? get selectedCategory {
    if (selectedCategoryId == null) {
      return null;
    }

    return categoriesById[selectedCategoryId];
  }

  Map<String, CategoryModel> categoriesById = {};
  String? selectedCategoryId;

  DashboardPeriod selectedPeriod = DashboardPeriod.today;

  DateTime? customStartDate;
  DateTime? customEndDate;

  bool loading = false;

  List<DashboardPauseSummary> pauseSummaries = [];
  List<SessionModel> sessions = [];
  List<DashboardCategorySummary> categories = [];
  List<CategoryModel> allCategories = [];

  void resetFilters() {
    selectedPeriod = DashboardPeriod.today;
    selectedCategoryId = null;

    customStartDate = null;
    customEndDate = null;

    notifyListeners();
  }

  Future<void> applyFilters({
    required DashboardPeriod period,
    String? categoryId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    selectedCategoryId = categoryId;

    if (period == DashboardPeriod.custom) {
      if (startDate == null || endDate == null) {
        return;
      }

      selectedPeriod = DashboardPeriod.custom;
      customStartDate = startDate;
      customEndDate = endDate;
    } else {
      selectedPeriod = period;
      customStartDate = null;
      customEndDate = null;
    }

    await loadDashboard();
  }

  Future<void> changeCustomPeriod(DateTime startDate, DateTime endDate) async {
    customStartDate = DateTime(startDate.year, startDate.month, startDate.day);

    customEndDate = DateTime(endDate.year, endDate.month, endDate.day);

    selectedPeriod = DashboardPeriod.custom;

    await loadDashboard();
  }

  Future<void> changeCategory(String? categoryId) async {
    if (selectedCategoryId == categoryId) {
      return;
    }

    selectedCategoryId = categoryId;

    await loadDashboard();
  }

  Future<void> loadDashboard() async {
    loading = true;
    notifyListeners();

    final range = _getPeriodRange(selectedPeriod);

    await _loadAllCategories();

    sessions = await sessionRepository.findFinishedBetween(
      range.start,
      range.end,
    );

    final sessionsWithPauses = <SessionModel>[];

    for (final session in sessions) {
      final pauses = await pauseRepository.findBySession(session.id);

      sessionsWithPauses.add(session.copyWith(pauses: pauses));
    }

    sessions = sessionsWithPauses;

    // Aplica o filtro de categoria depois de carregar
    // as sessões e suas pausas.
    if (selectedCategoryId != null) {
      sessions = sessions
          .where((session) => session.categoryId == selectedCategoryId)
          .toList();
    }

    await _loadCategorySummaries();
    await _loadPauseSummaries();

    loading = false;
    notifyListeners();
  }

  Future<void> _loadAllCategories() async {
    allCategories = await categoryRepository.findAll();

    categoriesById = {
      for (final category in allCategories) category.id: category,
    };
  }

  Future<CategoryModel?> getSessionCategory(SessionModel session) async {
    return categoryRepository.findById(session.categoryId);
  }

  Future<void> changePeriod(DashboardPeriod period) async {
    if (selectedPeriod == period) {
      return;
    }
    selectedPeriod = period;

    if (period != DashboardPeriod.custom) {
      customStartDate = null;
      customEndDate = null;
    }

    await loadDashboard();
  }

  /// Quantidade de sessões no período selecionado.
  int get sessionCount {
    return sessions.length;
  }

  /// Tempo total das sessões.
  Duration get totalTime {
    Duration total = Duration.zero;

    for (final session in sessions) {
      final end = session.endTime ?? DateTime.now();

      total += end.difference(session.startTime);
    }

    return total;
  }

  /// Tempo total das pausas.
  Duration get totalPauseTime {
    Duration total = Duration.zero;

    for (final session in sessions) {
      for (final pause in session.pauses) {
        total += pause.duration;
      }
    }

    return total;
  }

  ///
  /// Pausas que contam como tempo de trabalho não são descontadas.
  Duration get productiveTime {
    Duration total = Duration.zero;

    for (final session in sessions) {
      final end = session.endTime ?? DateTime.now();

      var sessionTime = end.difference(session.startTime);

      for (final pause in session.pauses) {
        if (!pause.countAsWorkTime) {
          sessionTime -= pause.duration;
        }
      }

      if (sessionTime.isNegative) {
        sessionTime = Duration.zero;
      }

      total += sessionTime;
    }

    return total;
  }

  Future<void> _loadPauseSummaries() async {
    final Map<String, Duration> totalByPause = {};
    final Map<String, int> countByPause = {};
    final Map<String, List<PauseModel>> pausesByPolicy = {};

    for (final session in sessions) {
      for (final pause in session.pauses) {
        totalByPause.update(
          pause.pausePolicyId,
          (value) => value + pause.duration,
          ifAbsent: () => pause.duration,
        );

        countByPause.update(
          pause.pausePolicyId,
          (value) => value + 1,
          ifAbsent: () => 1,
        );

        pausesByPolicy.putIfAbsent(pause.pausePolicyId, () => []);

        pausesByPolicy[pause.pausePolicyId]!.add(pause);
      }
    }

    final summaries = <DashboardPauseSummary>[];

    for (final pausePolicyId in totalByPause.keys) {
      final policy = await pausePolicyRepository.findById(pausePolicyId);

      if (policy == null) {
        continue;
      }

      summaries.add(
        DashboardPauseSummary(
          pausePolicy: policy,
          totalTime: totalByPause[pausePolicyId] ?? Duration.zero,
          count: countByPause[pausePolicyId] ?? 0,
          pauses: pausesByPolicy[pausePolicyId] ?? [],
        ),
      );
    }

    pauseSummaries = summaries;
  }

  Future<void> _loadCategorySummaries() async {
    final Map<String, Duration> totalByCategory = {};
    final Map<String, Duration> productiveByCategory = {};
    final Map<String, List<SessionModel>> sessionsByCategory = {};

    for (final session in sessions) {
      sessionsByCategory.putIfAbsent(session.categoryId, () => []);

      sessionsByCategory[session.categoryId]!.add(session);

      final end = session.endTime ?? DateTime.now();

      var total = end.difference(session.startTime);
      var productive = total;

      for (final pause in session.pauses) {
        if (!pause.countAsWorkTime) {
          productive -= pause.duration;
        }
      }

      if (productive.isNegative) {
        productive = Duration.zero;
      }

      totalByCategory.update(
        session.categoryId,
        (value) => value + total,
        ifAbsent: () => total,
      );

      productiveByCategory.update(
        session.categoryId,
        (value) => value + productive,
        ifAbsent: () => productive,
      );
    }

    final summaries = <DashboardCategorySummary>[];

    for (final categoryId in totalByCategory.keys) {
      final category = await categoryRepository.findById(categoryId);

      if (category != null) {
        categoriesById[categoryId] = category;
      }
      if (category == null) {
        continue;
      }

      summaries.add(
        DashboardCategorySummary(
          category: category,
          totalTime: totalByCategory[categoryId] ?? Duration.zero,
          productiveTime: productiveByCategory[categoryId] ?? Duration.zero,
          sessions: sessionsByCategory[categoryId] ?? [],
        ),
      );
    }

    categories = summaries;
  }

  DateTimeRange _getPeriodRange(DashboardPeriod period) {
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);

    switch (period) {
      case DashboardPeriod.today:
        return DateTimeRange(
          start: today,
          end: today.add(const Duration(days: 1)),
        );

      case DashboardPeriod.yesterday:
        return DateTimeRange(
          start: today.subtract(const Duration(days: 1)),
          end: today,
        );

      case DashboardPeriod.thisWeek:
        final startOfWeek = today.subtract(Duration(days: today.weekday - 1));

        return DateTimeRange(
          start: startOfWeek,
          end: startOfWeek.add(const Duration(days: 7)),
        );

      case DashboardPeriod.lastWeek:
        final startOfThisWeek = today.subtract(
          Duration(days: today.weekday - 1),
        );

        final startOfLastWeek = startOfThisWeek.subtract(
          const Duration(days: 7),
        );

        return DateTimeRange(start: startOfLastWeek, end: startOfThisWeek);

      case DashboardPeriod.thisMonth:
        final startOfMonth = DateTime(today.year, today.month, 1);

        final startOfNextMonth = DateTime(
          today.month == 12 ? today.year + 1 : today.year,
          today.month == 12 ? 1 : today.month + 1,
          1,
        );

        return DateTimeRange(start: startOfMonth, end: startOfNextMonth);

      case DashboardPeriod.lastMonth:
        final startOfThisMonth = DateTime(today.year, today.month, 1);

        final startOfLastMonth = DateTime(
          today.month == 1 ? today.year - 1 : today.year,
          today.month == 1 ? 12 : today.month - 1,
          1,
        );

        return DateTimeRange(start: startOfLastMonth, end: startOfThisMonth);

      case DashboardPeriod.last7Days:
        return DateTimeRange(
          start: today.subtract(const Duration(days: 6)),
          end: today.add(const Duration(days: 1)),
        );

      case DashboardPeriod.last30Days:
        return DateTimeRange(
          start: today.subtract(const Duration(days: 29)),
          end: today.add(const Duration(days: 1)),
        );
      case DashboardPeriod.custom:
        if (customStartDate == null || customEndDate == null) {
          final today = DateTime(now.year, now.month, now.day);

          return DateTimeRange(
            start: today,
            end: today.add(const Duration(days: 1)),
          );
        }

        final start = DateTime(
          customStartDate!.year,
          customStartDate!.month,
          customStartDate!.day,
        );

        final end = DateTime(
          customEndDate!.year,
          customEndDate!.month,
          customEndDate!.day,
        );

        return DateTimeRange(
          start: start,
          end: end.add(const Duration(days: 1)),
        );
    }
  }
}
