import 'package:tempohub/core/database/app_database.dart';

import 'package:tempohub/core/database/mappers/activity_policy_mapper.dart';

import 'package:tempohub/features/activity_policies/models/activity_policy_model.dart';
import 'package:tempohub/features/activity_policies/repositories/activity_policy_repository.dart';

class DriftActivityPolicyRepository implements ActivityPolicyRepository {
  final AppDatabase database;

  DriftActivityPolicyRepository(this.database);

  @override
  Future<void> save(ActivityPolicyModel policy) async {
    final companion = ActivityPolicyMapper.toCompanion(policy);
    await database.into(database.activityPolicies).insert(companion);
  }

  @override
  Future<void> update(ActivityPolicyModel policy) async {
    final companion = ActivityPolicyMapper.toCompanion(policy);
    await database.update(database.activityPolicies).replace(companion);
  }

  @override
  Future<ActivityPolicyModel?> findById(String id) async {
    final query = database.select(database.activityPolicies)
      ..where((table) => table.id.equals(id));
    final data = await query.getSingleOrNull();
    if (data == null) {
      return null;
    }
    return ActivityPolicyMapper.fromData(data);
  }

  @override
  Future<ActivityPolicyModel?> findByCategory(String categoryId) async {
    final query = database.select(database.activityPolicies)
      ..where((table) => table.categoryId.equals(categoryId));
    final data = await query.getSingleOrNull();

    if (data == null) {
      return null;
    }
    return ActivityPolicyMapper.fromData(data);
  }

  @override
  Future<List<ActivityPolicyModel>> findAll() async {
    final data = await database.select(database.activityPolicies).get();
    return data.map(ActivityPolicyMapper.fromData).toList();
  }
}
