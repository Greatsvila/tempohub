import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:tempohub/core/utils/duration_formatter.dart';
import 'package:tempohub/features/dashboard/controllers/dashboard_controller.dart';
import 'package:tempohub/features/dashboard/models/dashboard_period.dart';
import 'package:tempohub/features/dashboard/models/dashboard_category_summary.dart';
import 'package:tempohub/features/dashboard/models/dashboard_pause_summary.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardController>().loadDashboard();
    });
  }

  String _periodDateSubtitle(DashboardController controller) {
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);

    switch (controller.selectedPeriod) {
      case DashboardPeriod.today:
        return _formatDate(today);

      case DashboardPeriod.yesterday:
        return _formatDate(today.subtract(const Duration(days: 1)));

      case DashboardPeriod.thisWeek:
        final start = today.subtract(Duration(days: today.weekday - 1));

        final end = start.add(const Duration(days: 6));

        return '${_formatDate(start)} → ${_formatDate(end)}';

      case DashboardPeriod.lastWeek:
        final startOfThisWeek = today.subtract(
          Duration(days: today.weekday - 1),
        );

        final start = startOfThisWeek.subtract(const Duration(days: 7));

        final end = start.add(const Duration(days: 6));

        return '${_formatDate(start)} → ${_formatDate(end)}';

      case DashboardPeriod.thisMonth:
        final start = DateTime(today.year, today.month, 1);

        final end = DateTime(today.year, today.month + 1, 0);

        return '${_formatDate(start)} → ${_formatDate(end)}';

      case DashboardPeriod.lastMonth:
        final start = DateTime(today.year, today.month - 1, 1);

        final end = DateTime(today.year, today.month, 0);

        return '${_formatDate(start)} → ${_formatDate(end)}';

      case DashboardPeriod.last7Days:
        final start = today.subtract(const Duration(days: 6));

        return '${_formatDate(start)} → ${_formatDate(today)}';

      case DashboardPeriod.last30Days:
        final start = today.subtract(const Duration(days: 29));

        return '${_formatDate(start)} → ${_formatDate(today)}';

      case DashboardPeriod.custom:
        if (controller.customStartDate == null ||
            controller.customEndDate == null) {
          return 'Selecione um período';
        }

        return '${_formatDate(controller.customStartDate!)} → '
            '${_formatDate(controller.customEndDate!)}';
    }
  }

  String _periodTitle(DashboardController controller) {
    switch (controller.selectedPeriod) {
      case DashboardPeriod.today:
        return 'Hoje';

      case DashboardPeriod.yesterday:
        return 'Ontem';

      case DashboardPeriod.thisWeek:
        return 'Esta semana';

      case DashboardPeriod.lastWeek:
        return 'Semana passada';

      case DashboardPeriod.thisMonth:
        return 'Este mês';

      case DashboardPeriod.lastMonth:
        return 'Mês passado';

      case DashboardPeriod.last7Days:
        return 'Últimos 7 dias';

      case DashboardPeriod.last30Days:
        return 'Últimos 30 dias';
      case DashboardPeriod.custom:
        if (controller.customStartDate == null ||
            controller.customEndDate == null) {
          return 'Personalizado';
        }

        return '${_formatDate(controller.customStartDate!)} → '
            '${_formatDate(controller.customEndDate!)}';
    }
  }

  String _periodTitleFromValues(
    DashboardPeriod period,
    DateTime? startDate,
    DateTime? endDate,
  ) {
    switch (period) {
      case DashboardPeriod.today:
        return 'Hoje';

      case DashboardPeriod.yesterday:
        return 'Ontem';

      case DashboardPeriod.thisWeek:
        return 'Esta semana';

      case DashboardPeriod.lastWeek:
        return 'Semana passada';

      case DashboardPeriod.thisMonth:
        return 'Este mês';

      case DashboardPeriod.lastMonth:
        return 'Mês passado';

      case DashboardPeriod.last7Days:
        return 'Últimos 7 dias';

      case DashboardPeriod.last30Days:
        return 'Últimos 30 dias';

      case DashboardPeriod.custom:
        if (startDate == null || endDate == null) {
          return 'Personalizado';
        }

        return '${_formatDate(startDate)} → ${_formatDate(endDate)}';
    }
  }

  String _categoryTitle(DashboardController controller, String? categoryId) {
    if (categoryId == null) {
      return 'Todas';
    }

    final category = controller.categoriesById[categoryId];

    return category?.name ?? 'Categoria';
  }

  Future<void> showFilters(BuildContext context) async {
    final controller = context.read<DashboardController>();

    DateTime? customStartDate = controller.customStartDate;
    DateTime? customEndDate = controller.customEndDate;

    DashboardPeriod selectedPeriod = controller.selectedPeriod;
    String? selectedCategoryId = controller.selectedCategoryId;

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            String formatDate(DateTime? date) {
              if (date == null) {
                return 'Selecionar data';
              }

              return '${date.day.toString().padLeft(2, '0')}/'
                  '${date.month.toString().padLeft(2, '0')}/'
                  '${date.year}';
            }

            Future<void> selectStartDate() async {
              final selected = await showDatePicker(
                context: context,
                initialDate: customStartDate ?? DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
              );

              if (selected == null) {
                return;
              }

              setModalState(() {
                customStartDate = selected;

                // Se a data final for anterior à inicial,
                // ajustamos a data final automaticamente.
                if (customEndDate != null &&
                    customEndDate!.isBefore(selected)) {
                  customEndDate = selected;
                }

                selectedPeriod = DashboardPeriod.custom;
              });
            }

            Future<void> selectEndDate() async {
              final selected = await showDatePicker(
                context: context,
                initialDate: customEndDate ?? customStartDate ?? DateTime.now(),
                firstDate: customStartDate ?? DateTime(2000),
                lastDate: DateTime(2100),
              );

              if (selected == null) {
                return;
              }

              setModalState(() {
                customEndDate = selected;
                selectedPeriod = DashboardPeriod.custom;
              });
            }

            return SafeArea(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.85,
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Filtros',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // =========================================================
                      // PERÍODO
                      // =========================================================
                      ExpansionTile(
                        initiallyExpanded: false,
                        leading: const Icon(Icons.date_range),
                        title: const Text(
                          'Período',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          _periodTitleFromValues(
                            selectedPeriod,
                            customStartDate,
                            customEndDate,
                          ),
                        ),
                        children: [
                          RadioGroup<DashboardPeriod>(
                            groupValue: selectedPeriod,
                            onChanged: (value) {
                              if (value == null) return;

                              setModalState(() {
                                selectedPeriod = value;
                              });
                            },
                            child: Column(
                              children: [
                                RadioListTile<DashboardPeriod>(
                                  value: DashboardPeriod.today,
                                  title: const Text('Hoje'),
                                ),

                                RadioListTile<DashboardPeriod>(
                                  value: DashboardPeriod.yesterday,
                                  title: const Text('Ontem'),
                                ),

                                RadioListTile<DashboardPeriod>(
                                  value: DashboardPeriod.thisWeek,
                                  title: const Text('Esta semana'),
                                ),

                                RadioListTile<DashboardPeriod>(
                                  value: DashboardPeriod.lastWeek,
                                  title: const Text('Semana passada'),
                                ),

                                RadioListTile<DashboardPeriod>(
                                  value: DashboardPeriod.thisMonth,
                                  title: const Text('Este mês'),
                                ),

                                RadioListTile<DashboardPeriod>(
                                  value: DashboardPeriod.lastMonth,
                                  title: const Text('Mês passado'),
                                ),

                                RadioListTile<DashboardPeriod>(
                                  value: DashboardPeriod.last7Days,
                                  title: const Text('Últimos 7 dias'),
                                ),

                                RadioListTile<DashboardPeriod>(
                                  value: DashboardPeriod.last30Days,
                                  title: const Text('Últimos 30 dias'),
                                ),

                                RadioListTile<DashboardPeriod>(
                                  value: DashboardPeriod.custom,
                                  title: const Text('Personalizado'),
                                ),
                              ],
                            ),
                          ),

                          if (selectedPeriod == DashboardPeriod.custom) ...[
                            const Divider(),

                            ListTile(
                              leading: const Icon(Icons.calendar_today),
                              title: const Text('Data inicial'),
                              subtitle: Text(formatDate(customStartDate)),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: selectStartDate,
                            ),

                            ListTile(
                              leading: const Icon(Icons.event),
                              title: const Text('Data final'),
                              subtitle: Text(formatDate(customEndDate)),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: selectEndDate,
                            ),
                          ],
                        ],
                      ),

                      // =========================================================
                      // CATEGORIA
                      // =========================================================
                      ExpansionTile(
                        initiallyExpanded: false,
                        leading: const Icon(Icons.category_outlined),
                        title: const Text(
                          'Categoria',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          _categoryTitle(controller, selectedCategoryId),
                        ),
                        children: [
                          RadioGroup<String?>(
                            groupValue: selectedCategoryId,
                            onChanged: (value) {
                              setModalState(() {
                                selectedCategoryId = value;
                              });
                            },
                            child: Column(
                              children: [
                                RadioListTile<String?>(
                                  value: null,
                                  title: const Text('Todas'),
                                ),

                                ...controller.allCategories.map((category) {
                                  return RadioListTile<String?>(
                                    value: category.id,
                                    title: Text(category.name),
                                    secondary: Text(
                                      category.icon,
                                      style: const TextStyle(fontSize: 22),
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () async {
                            if (selectedPeriod == DashboardPeriod.custom) {
                              if (customStartDate == null ||
                                  customEndDate == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Selecione a data inicial e a data final.',
                                    ),
                                  ),
                                );

                                return;
                              }
                            }

                            await controller.applyFilters(
                              period: selectedPeriod,
                              categoryId: selectedCategoryId,
                              startDate: customStartDate,
                              endDate: customEndDate,
                            );

                            if (context.mounted) {
                              Navigator.pop(context);
                            }
                          },
                          child: const Text('Aplicar filtros'),
                        ),
                      ),

                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<DashboardController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            tooltip: 'Filtros',
            onPressed: () {
              showFilters(context);
            },
          ),
        ],
      ),
      body: controller.loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: controller.loadDashboard,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(
                    _periodTitle(controller),
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    _periodDateSubtitle(controller),
                    style: TextStyle(color: Colors.grey.shade600),
                  ),

                  const SizedBox(height: 20),

                  _buildSummaryCard(controller),

                  const SizedBox(height: 24),

                  const Text(
                    'Por categoria',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 24),

                  if (controller.categories.isEmpty)
                    _buildEmptyCard()
                  else
                    ...controller.categories.map(
                      (category) => _buildCategoryCard(category),
                    ),
                  const SizedBox(height: 12),

                  const Text(
                    'Pausas',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 24),

                  if (controller.pauseSummaries.isEmpty)
                    _buildEmptyCard()
                  else
                    ...controller.pauseSummaries.map(
                      (pause) => _buildPauseCard(pause),
                    ),

                  const SizedBox(height: 24),

                  const Text(
                    'Sessões',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 12),

                  if (controller.sessions.isEmpty)
                    _buildEmptyCard()
                  else
                    ...controller.sessions.map(
                      (session) => _buildSessionCard(controller, session),
                    ),
                ],
              ),
            ),
    );
  }

  Widget _buildPauseCard(DashboardPauseSummary summary) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ExpansionTile(
        leading: Text(
          summary.pausePolicy.icon ?? '⏸️',
          style: const TextStyle(fontSize: 28),
        ),

        title: Text(
          summary.pausePolicy.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Text(
          '${summary.count} '
          '${summary.count == 1 ? 'pausa' : 'pausas'}',
        ),

        trailing: Text(
          DurationFormatter.format(summary.totalTime),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        children: [
          const Divider(height: 1),

          ...summary.pauses.map((pause) => _buildPauseDetailItem(pause)),
        ],
      ),
    );
  }

  Widget _buildPauseDetailItem(dynamic pause) {
    final start = pause.startTime;
    final end = pause.endTime;

    String formatHour(DateTime dateTime) {
      return '${dateTime.hour.toString().padLeft(2, '0')}:'
          '${dateTime.minute.toString().padLeft(2, '0')}';
    }

    String formatDate(DateTime dateTime) {
      return '${dateTime.day.toString().padLeft(2, '0')}/'
          '${dateTime.month.toString().padLeft(2, '0')}/'
          '${dateTime.year}';
    }

    return ListTile(
      dense: true,

      leading: const Icon(Icons.pause_circle_outline, size: 22),

      title: Text(
        formatDate(start),
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),

      subtitle: Text(
        end == null
            ? '${formatHour(start)} → Em andamento'
            : '${formatHour(start)} → ${formatHour(end)}',
      ),

      trailing: end == null
          ? null
          : Text(
              DurationFormatter.format(end.difference(start)),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
    );
  }

  Widget _buildSummaryCard(DashboardController controller) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text('Tempo produtivo', style: TextStyle(fontSize: 16)),

            const SizedBox(height: 8),

            Text(
              DurationFormatter.format(controller.productiveTime),
              style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            const Divider(),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _buildSummaryItem(
                    'Tempo total',
                    DurationFormatter.format(controller.totalTime),
                  ),
                ),

                Expanded(
                  child: _buildSummaryItem(
                    'Pausas',
                    DurationFormatter.format(controller.totalPauseTime),
                  ),
                ),

                Expanded(
                  child: _buildSummaryItem(
                    'Sessões',
                    controller.sessionCount.toString(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSessionCard(DashboardController controller, dynamic session) {
    final start = session.startTime;
    final end = session.endTime;

    final category = controller.categoriesById[session.categoryId];

    String formatHour(DateTime dateTime) {
      return '${dateTime.hour.toString().padLeft(2, '0')}:'
          '${dateTime.minute.toString().padLeft(2, '0')}';
    }

    String formatDate(DateTime dateTime) {
      return '${dateTime.day.toString().padLeft(2, '0')}/'
          '${dateTime.month.toString().padLeft(2, '0')}';
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Text(
          category?.icon ?? '⏱️',
          style: const TextStyle(fontSize: 28),
        ),

        title: Text(
          category?.name ?? 'Categoria não encontrada',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Text(
          '${formatDate(start)} • ${formatHour(start)}'
          '${end != null ? ' → ${formatHour(end)}' : ''}'
          '\n'
          '${end == null ? 'Sessão em andamento' : 'Duração: ${DurationFormatter.format(end.difference(start))}'}',
        ),

        isThreeLine: true,
      ),
    );
  }

  Widget _buildSummaryItem(String title, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 4),

        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  Widget _buildCategoryCard(DashboardCategorySummary summary) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ExpansionTile(
        leading: Text(
          summary.category.icon,
          style: const TextStyle(fontSize: 28),
        ),

        title: Text(
          summary.category.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Text(
          'Produtivo: '
          '${DurationFormatter.format(summary.productiveTime)}',
        ),

        trailing: Text(
          DurationFormatter.format(summary.totalTime),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        children: [
          const Divider(height: 1),

          ...summary.sessions.map(
            (session) => _buildCategorySessionItem(session),
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySessionItem(dynamic session) {
    final start = session.startTime;
    final end = session.endTime;

    String formatHour(DateTime dateTime) {
      return '${dateTime.hour.toString().padLeft(2, '0')}:'
          '${dateTime.minute.toString().padLeft(2, '0')}';
    }

    String formatDate(DateTime dateTime) {
      return '${dateTime.day.toString().padLeft(2, '0')}/'
          '${dateTime.month.toString().padLeft(2, '0')}/'
          '${dateTime.year}';
    }

    return ListTile(
      dense: true,

      leading: const Icon(Icons.timer_outlined, size: 22),

      title: Text(
        formatDate(start),
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),

      subtitle: Text(
        end == null
            ? '${formatHour(start)} → Em andamento'
            : '${formatHour(start)} → ${formatHour(end)}',
      ),

      trailing: end == null
          ? null
          : Text(
              DurationFormatter.format(end.difference(start)),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
    );
  }

  Widget _buildEmptyCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Text(
            'Nenhum registro hoje.',
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }
}
