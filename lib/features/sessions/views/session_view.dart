import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:tempohub/features/sessions/controllers/session_controller.dart';
import 'package:tempohub/features/categories/models/category_model.dart';
import 'package:tempohub/features/pauses/controllers/pause_controller.dart';
import 'package:tempohub/features/pause_policies/models/pause_policy_model.dart';
import 'package:tempohub/features/sessions/widgets/session_summary_bottom_sheet.dart';
import 'package:tempohub/features/sessions/widgets/active_session_header.dart';
import 'package:tempohub/features/sessions/widgets/session_action_buttons.dart';

class SessionView extends StatefulWidget {
  const SessionView({super.key});

  @override
  State<SessionView> createState() => _SessionViewState();
}

class _SessionViewState extends State<SessionView> with WidgetsBindingObserver {
  // ============================================================
  // SINCRONIZAÇÃO DA SESSÃO E PAUSAS
  // ============================================================

  Future<void> _syncSessionState() async {
    if (!mounted) return;

    final sessionController = context.read<SessionController>();
    final pauseController = context.read<PauseController>();

    // Recarrega a sessão diretamente do banco.
    await sessionController.loadActiveSession();

    if (!mounted) return;

    final session = sessionController.activeSession;

    // Não existe sessão ativa.
    if (session == null) {
      pauseController.clear();
      return;
    }

    // Recarrega a pausa ativa diretamente do banco.
    //
    // Isso é importante principalmente quando o Android
    // encerrou automaticamente uma pausa enquanto o aplicativo
    // estava em segundo plano.
    await pauseController.loadActivePause(session.id, sessionController);

    if (!mounted) return;

    // Garante que a lista de pausas da sessão esteja atualizada.
    await pauseController.refreshSessionPauses(sessionController, session.id);
  }

  // ============================================================
  // CICLO DE VIDA DO APLICATIVO
  // ============================================================

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _syncSessionState();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    // Quando o usuário volta para o aplicativo.
    if (state == AppLifecycleState.resumed) {
      _syncSessionState();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // ============================================================
  // MODAL DE CATEGORIAS
  // ============================================================

  void _showCategoryModal(BuildContext context) {
    final controller = context.read<SessionController>();

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return FutureBuilder<List<CategoryModel>>(
          future: controller.loadCategories(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const SizedBox(
                height: 250,
                child: Center(child: CircularProgressIndicator()),
              );
            }

            if (snapshot.hasError) {
              return SizedBox(
                height: 250,
                child: Center(
                  child: Text(
                    'Erro ao carregar categorias.\n${snapshot.error}',
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }

            final categories = snapshot.data ?? [];

            if (categories.isEmpty) {
              return const SizedBox(
                height: 250,
                child: Center(child: Text('Nenhuma categoria cadastrada.')),
              );
            }

            return SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Iniciar Sessão',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  ...categories.map(
                    (category) => ListTile(
                      leading: Text(category.icon),
                      title: Text(category.name),
                      onTap: () async {
                        await controller.startSession(category);

                        if (context.mounted) {
                          Navigator.pop(context);
                        }
                      },
                    ),
                  ),

                  const SizedBox(height: 12),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ============================================================
  // MODAL DE PAUSAS
  // ============================================================

  void _showPausePolicyModal(BuildContext context) {
    final sessionController = context.read<SessionController>();
    final pauseController = context.read<PauseController>();

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return FutureBuilder<List<PausePolicyModel>>(
          future: pauseController.loadPausePolicies(
            sessionController.activeSession!.categoryId,
          ),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const SizedBox(
                height: 250,
                child: Center(child: CircularProgressIndicator()),
              );
            }

            if (snapshot.hasError) {
              return SizedBox(
                height: 250,
                child: Center(
                  child: Text(
                    'Erro ao carregar pausas.\n${snapshot.error}',
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }

            final policies = snapshot.data ?? [];

            if (policies.isEmpty) {
              return const SizedBox(
                height: 250,
                child: Center(child: Text('Nenhuma pausa cadastrada.')),
              );
            }

            return SafeArea(
              child: ListView(
                shrinkWrap: true,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Escolha uma pausa',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  ...policies.map(
                    (policy) => ListTile(
                      leading: Text(policy.icon ?? '⏸'),
                      title: Text(policy.name),
                      onTap: () async {
                        await pauseController.startPause(
                          sessionId: sessionController.activeSession!.id,
                          pausePolicyId: policy.id,
                          sessionController: sessionController,
                        );

                        if (context.mounted) {
                          Navigator.pop(context);
                        }
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ============================================================
  // AVISO DE PAUSA
  // ============================================================

  void _checkPauseWarning() {
    final pauseController = context.read<PauseController>();

    if (!pauseController.consumeWarningBeforeEnd()) {
      return;
    }

    final policy = pauseController.activePausePolicy;

    if (policy == null) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('A pausa "${policy.name}" está próxima do limite.'),
        duration: const Duration(seconds: 5),
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    final sessionController = context.watch<SessionController>();

    final pauseController = context.watch<PauseController>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _checkPauseWarning();
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text('TempoHub')),

      body: sessionController.activeSession == null
          ? Center(
              child: ElevatedButton.icon(
                onPressed: () => _showCategoryModal(context),
                icon: const Icon(Icons.play_arrow),
                label: const Text('Iniciar Sessão'),
              ),
            )
          : SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Card(
                      elevation: 2,
                      margin: EdgeInsets.zero,
                      clipBehavior: Clip.antiAlias,
                      child: IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // ======================================================
                            // SESSÃO
                            // ======================================================
                            Expanded(
                              flex: 3,
                              child: ActiveSessionHeader(
                                category: sessionController.activeCategory!,
                                productiveTime:
                                    sessionController.productiveTime,
                                startTime:
                                    sessionController.activeSession!.startTime,
                                isPaused: pauseController.isPaused,
                                pausePolicy: pauseController.activePausePolicy,
                                pauseDuration:
                                    pauseController.currentPauseDuration,
                              ),
                            ),

                            const VerticalDivider(
                              width: 1,
                              thickness: 1,
                              indent: 0,
                              endIndent: 0,
                            ),

                            // ======================================================
                            // BOTÕES
                            // ======================================================
                            Expanded(
                              flex: 2,
                              child: SessionActionButtons(
                                isPaused: pauseController.isPaused,

                                onPause: () {
                                  _showPausePolicyModal(context);
                                },

                                onResume: () async {
                                  await pauseController.finishPause(
                                    sessionController: sessionController,
                                  );
                                },

                                onFinish: () {
                                  if (pauseController.isPaused) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Finalize a pausa antes de encerrar a sessão.',
                                        ),
                                      ),
                                    );

                                    return;
                                  }

                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    builder: (_) {
                                      return SessionSummaryBottomSheet(
                                        session:
                                            sessionController.activeSession!,
                                        category:
                                            sessionController.activeCategory!,
                                        pauses: sessionController
                                            .activeSession!
                                            .pauses,

                                        onConfirm: (observation) async {
                                          Navigator.pop(context);

                                          await sessionController.finishSession(
                                            observation: observation,
                                          );

                                          pauseController.clear();

                                          if (context.mounted) {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              const SnackBar(
                                                content: Text(
                                                  'Sessão encerrada com sucesso!',
                                                ),
                                              ),
                                            );
                                          }
                                        },
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
