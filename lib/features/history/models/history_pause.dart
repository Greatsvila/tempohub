import 'package:tempohub/features/pauses/models/pause_model.dart';
import 'package:tempohub/features/pause_policies/models/pause_policy_model.dart';

class HistoryPause {
  final PauseModel pause;
  final PausePolicyModel policy;

  const HistoryPause({required this.pause, required this.policy});
}
