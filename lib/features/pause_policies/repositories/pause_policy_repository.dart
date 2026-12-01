import 'package:tempohub/features/pause_policies/models/pause_policy_model.dart';

abstract class PausePolicyRepository {
  Future<void> save(PausePolicyModel policy);

  Future<void> update(PausePolicyModel policy);

  Future<PausePolicyModel?> findById(String id);

  Future<List<PausePolicyModel>> findByCategory(String categoryId);

  Future<List<PausePolicyModel>> findAll();
}
