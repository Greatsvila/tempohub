import 'package:tempohub/core/database/app_database.dart';
import 'package:tempohub/core/database/mappers/pause_policy_mapper.dart';
import 'package:tempohub/features/pause_policies/models/pause_policy_model.dart';
import 'package:tempohub/features/pause_policies/repositories/pause_policy_repository.dart';

class DriftPausePolicyRepository implements PausePolicyRepository {
  final AppDatabase database;

  DriftPausePolicyRepository(this.database);

  @override
  Future<void> save(PausePolicyModel policy) async {
    await database
        .into(database.pausePolicies)
        .insert(PausePolicyMapper.toCompanion(policy));
  }

  @override
  Future<void> update(PausePolicyModel policy) async {
    await (database.update(database.pausePolicies)
          ..where((tbl) => tbl.id.equals(policy.id)))
        .write(PausePolicyMapper.toCompanion(policy));
  }

  @override
  Future<PausePolicyModel?> findById(String id) async {
    final data = await (database.select(
      database.pausePolicies,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
    if (data == null) {
      return null;
    }
    return PausePolicyMapper.fromData(data);
  }

  @override
  Future<List<PausePolicyModel>> findByCategory(String categoryId) async {
    final data = await (database.select(
      database.pausePolicies,
    )..where((tbl) => tbl.categoryId.equals(categoryId))).get();
    return data.map(PausePolicyMapper.fromData).toList();
  }

  @override
  Future<List<PausePolicyModel>> findAll() async {
    final data = await database.select(database.pausePolicies).get();
    return data.map(PausePolicyMapper.fromData).toList();
  }
}
