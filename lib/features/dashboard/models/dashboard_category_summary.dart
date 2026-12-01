import 'package:tempohub/features/categories/models/category_model.dart';
import 'package:tempohub/features/sessions/models/session_model.dart';

class DashboardCategorySummary {
  final CategoryModel category;
  final Duration totalTime;
  final Duration productiveTime;
  final List<SessionModel> sessions;

  const DashboardCategorySummary({
    required this.category,
    required this.totalTime,
    required this.productiveTime,
    required this.sessions,
  });
}
