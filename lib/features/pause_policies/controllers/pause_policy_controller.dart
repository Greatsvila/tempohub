import 'package:flutter/foundation.dart';
import 'package:tempohub/features/pause_policies/models/pause_policy_model.dart';
import 'package:tempohub/features/pause_policies/repositories/pause_policy_repository.dart';

class PausePolicyController extends ChangeNotifier {
  final PausePolicyRepository repository;

  PausePolicyController(this.repository);

  List<PausePolicyModel> policies = [];

  bool loading = false;

  Future<void> loadPolicies(String categoryId) async {
    loading = true;
    notifyListeners();

    try {
      policies = await repository.findByCategory(categoryId);
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> loadAllPolicies() async {
    loading = true;
    notifyListeners();

    try {
      policies = await repository.findAll();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> savePolicy(PausePolicyModel policy) async {
    await repository.save(policy);

    await loadPolicies(policy.categoryId);
  }

  Future<void> updatePolicy(PausePolicyModel policy) async {
    await repository.update(policy);

    await loadPolicies(policy.categoryId);
  }
}
