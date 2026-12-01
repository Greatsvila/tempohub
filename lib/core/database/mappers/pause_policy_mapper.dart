import 'package:drift/drift.dart';

import 'package:tempohub/core/database/app_database.dart';
import 'package:tempohub/features/pause_policies/models/pause_policy_model.dart';

class PausePolicyMapper {
  static PausePoliciesCompanion toCompanion(PausePolicyModel policy) {
    return PausePoliciesCompanion(
      id: Value(policy.id),
      categoryId: Value(policy.categoryId),
      name: Value(policy.name),
      maxDuration: Value(policy.maxDuration),
      warningBeforeEnd: Value(policy.warningBeforeEnd),
      warningAfterExceeded: Value(policy.warningAfterExceeded),
      autoClose: Value(policy.autoClose),
      countAsWorkTime: Value(policy.countAsWorkTime),
      isEnabled: Value(policy.isEnabled),
      sortOrder: Value(policy.sortOrder),
      icon: Value(policy.icon),
      color: Value(policy.color),
    );
  }

  static PausePolicyModel fromData(PausePolicy data) {
    return PausePolicyModel(
      id: data.id,
      categoryId: data.categoryId,
      name: data.name,
      maxDuration: data.maxDuration,
      warningBeforeEnd: data.warningBeforeEnd,
      warningAfterExceeded: data.warningAfterExceeded,
      autoClose: data.autoClose,
      countAsWorkTime: data.countAsWorkTime,
      isEnabled: data.isEnabled,
      sortOrder: data.sortOrder,
      icon: data.icon,
      color: data.color,
    );
  }
}
