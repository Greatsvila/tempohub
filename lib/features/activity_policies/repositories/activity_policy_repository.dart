import 'package:tempohub/features/activity_policies/models/activity_policy_model.dart';

abstract class ActivityPolicyRepository {
  Future<void> save(ActivityPolicyModel policy);

  Future<void> update(ActivityPolicyModel policy);

  Future<ActivityPolicyModel?> findById(String id);

  Future<ActivityPolicyModel?> findByCategory(String categoryId);

  Future<List<ActivityPolicyModel>> findAll();
}
