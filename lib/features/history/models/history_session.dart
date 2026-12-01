import 'package:tempohub/features/categories/models/category_model.dart';
import 'package:tempohub/features/sessions/models/session_model.dart';
import 'package:tempohub/features/history/models/history_pause.dart';

class HistorySession {
  final SessionModel session;
  final CategoryModel category;
  final List<HistoryPause> pauses;

  const HistorySession({
    required this.session,
    required this.category,
    required this.pauses,
  });
}
