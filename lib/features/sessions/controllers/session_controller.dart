import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:tempohub/features/categories/repositories/category_repository.dart';
import 'package:tempohub/features/sessions/models/session_model.dart';
import 'package:tempohub/features/categories/models/category_model.dart';
import 'package:tempohub/features/sessions/repositories/session_repository.dart';
import 'package:tempohub/features/pauses/models/pause_model.dart';
import 'package:tempohub/core/utils/time_calculator.dart';
import 'package:tempohub/features/pause_policies/repositories/pause_policy_repository.dart';
import 'package:uuid/uuid.dart';

class SessionController extends ChangeNotifier {
  //Dependencias

  final SessionRepository repository;

  final CategoryRepository categoryRepository;

  final PausePolicyRepository pausePolicyRepository;

  SessionController(
    this.repository,
    this.categoryRepository,
    this.pausePolicyRepository,
  );

  //Estado

  SessionModel? activeSession;
  CategoryModel? activeCategory;
  Timer? timer;

  Duration get elapsedTime {
    if (activeSession == null) {
      return Duration.zero;
    }

    return DateTime.now().difference(activeSession!.startTime);
  }

  Duration get productiveTime {
    if (activeSession == null) {
      return Duration.zero;
    }

    return TimeCalculator.calculate(activeSession!).productiveTime;
  }

  //Getters

  bool get hasActiveSession => activeSession != null;

  Future<void> startSession(CategoryModel category) async {
    final existente = await repository.findActive();

    if (existente != null) {
      await loadActiveSession();
      return;
    }

    final session = SessionModel(
      id: const Uuid().v4(),
      categoryId: category.id,
      startTime: DateTime.now(),
    );

    await repository.save(session);

    await loadActiveSession();
  }

  Future<void> loadActiveSession() async {
    final session = await repository.findActive();

    if (session == null) {
      activeSession = null;
      activeCategory = null;

      _stopTimer();

      notifyListeners();
      return;
    }

    final category = await categoryRepository.findById(session.categoryId);

    activeSession = session;

    if (category == null) {
      activeCategory = null;
    } else {
      activeCategory = category;
    }

    _startTimer();

    notifyListeners();
  }

  Future<void> finishSession({String? observation}) async {
    if (activeSession == null) return;

    final sessionAtualizada = activeSession!.copyWith(
      endTime: DateTime.now(),
      observation: observation,
    );

    await repository.update(sessionAtualizada);

    activeSession = null;
    activeCategory = null;

    _stopTimer();

    notifyListeners();
  }

  void _startTimer() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(milliseconds: 200), (_) {
      if (activeSession == null) return;

      notifyListeners();
    });
  }

  void _stopTimer() {
    timer?.cancel();
  }

  Future<List<CategoryModel>> loadCategories() async {
    return await categoryRepository.findAll();
  }

  void updatePauses(List<PauseModel> pauses) {
    if (activeSession == null) return;

    activeSession = activeSession!.copyWith(pauses: pauses);

    notifyListeners();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }
}
