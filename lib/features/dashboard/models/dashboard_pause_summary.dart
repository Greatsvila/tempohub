import 'package:tempohub/features/pause_policies/models/pause_policy_model.dart';
import 'package:tempohub/features/pauses/models/pause_model.dart';

class DashboardPauseSummary {
  final PausePolicyModel pausePolicy;
  final Duration totalTime;
  final int count;
  final List<PauseModel> pauses;

  const DashboardPauseSummary({
    required this.pausePolicy,
    required this.totalTime,
    required this.count,
    required this.pauses,
  });
}
