import 'package:drift/drift.dart';

import 'package:tempohub/core/database/app_database.dart';

import 'package:tempohub/features/activity_policies/models/activity_policy_model.dart';

class ActivityPolicyMapper {
  static ActivityPoliciesCompanion toCompanion(ActivityPolicyModel policy) {
    return ActivityPoliciesCompanion(
      id: Value(policy.id),
      categoryId: Value(policy.categoryId),
      targetSessionDuration: Value(policy.targetSessionDuration),
      targetDailyDuration: Value(policy.targetDailyDuration),
      allowOvertime: Value(policy.allowOvertime),
      autoClosePause: Value(policy.autoClosePause),
      notificationsEnabled: Value(policy.notificationsEnabled),
    );
  }

  static ActivityPolicyModel fromData(ActivityPolicy data) {
    return ActivityPolicyModel(
      id: data.id,
      categoryId: data.categoryId,
      targetSessionDuration: data.targetSessionDuration,
      targetDailyDuration: data.targetDailyDuration,
      allowOvertime: data.allowOvertime,
      autoClosePause: data.autoClosePause,
      notificationsEnabled: data.notificationsEnabled,
    );
  }
}
