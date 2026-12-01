import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tempohub/features/categories/repositories/category_repository.dart';
import 'package:tempohub/features/categories/models/category_model.dart';
import 'package:tempohub/features/activity_policies/models/activity_policy_model.dart';
import 'package:tempohub/features/activity_policies/repositories/activity_policy_repository.dart';
import 'package:tempohub/features/pause_policies/repositories/pause_policy_repository.dart';
import 'package:tempohub/features/pause_policies/models/pause_policy_model.dart';
import 'package:tempohub/features/sessions/models/session_model.dart';
import 'package:tempohub/features/sessions/repositories/session_repository.dart';
import 'package:uuid/uuid.dart';

class DatabaseTestPage extends StatefulWidget {
  const DatabaseTestPage({super.key});

  @override
  State<DatabaseTestPage> createState() => _DatabaseTestPageState();
}

class _DatabaseTestPageState extends State<DatabaseTestPage> {
  // 👇 É AQUI que entram essas variáveis
  final List<String> logs = [];

  void _logSucesso(String mensagem) {
    _addLog('✅ $mensagem');
  }

  void _logErro(Object erro) {
    _addLog('❌ Erro: $erro');
  }

  void _logInfo(String mensagem) {
    _addLog('ℹ️ $mensagem');
  }

  void _addLog(String mensagem) {
    setState(() {
      logs.add(mensagem);
    });
  }

  String? _ultimaCategoriaId;

  String? _ultimaPolicyId;

  String? _ultimaPausePolicyId;

  String? _ultimaSessionId;

  Future<void> _salvarCategoria() async {
    try {
      final repository = context.read<CategoryRepository>();

      final categoria = CategoryModel(
        id: const Uuid().v4(),
        name: 'Trabalho',
        icon: '💼',
        countForWorkHours: true,
        isDefault: false,
        isArchived: false,
        sortOrder: 0,
      );
      _ultimaCategoriaId = categoria.id;
      await repository.save(categoria);

      _logSucesso('Categoria salva com sucesso!');
      _logInfo('ID: ${categoria.id}');
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _listarCategorias() async {
    try {
      final repository = context.read<CategoryRepository>();

      final categorias = await repository.findAll();

      _logInfo('Encontradas ${categorias.length} categorias');

      for (final categoria in categorias) {
        _addLog(categoria.name);
      }
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _buscarCategoria() async {
    try {
      if (_ultimaCategoriaId == null) {
        _logErro('Nenhuma categoria foi salva ainda.');
        return;
      }
      final repository = context.read<CategoryRepository>();

      final categoria = await repository.findById(_ultimaCategoriaId!);

      if (categoria == null) {
        _logErro('Categoria não encontrada.');
        return;
      }

      _logSucesso('Categoria encontrada!');
      _logInfo('ID: ${categoria.id}');
      _addLog('Nome: ${categoria.name}');
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _arquivarCategoria() async {
    try {
      if (_ultimaCategoriaId == null) {
        _logErro('Nenhuma categoria foi salva ainda.');
        return;
      }
      final repository = context.read<CategoryRepository>();

      await repository.archive(_ultimaCategoriaId!);

      _logSucesso('Categoria arquivada com sucesso!');
      _logInfo('ID: $_ultimaCategoriaId');
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _salvarActivityPolicy() async {
    try {
      if (_ultimaCategoriaId == null) {
        _logErro('Nenhuma categoria foi salva ainda.');
        return;
      }

      final repository = context.read<ActivityPolicyRepository>();

      final policy = ActivityPolicyModel(
        id: const Uuid().v4(),
        categoryId: _ultimaCategoriaId!,
        targetSessionDuration: 60,
        targetDailyDuration: 480,
        allowOvertime: true,
        autoClosePause: true,
        notificationsEnabled: true,
      );

      final existente = await repository.findByCategory(_ultimaCategoriaId!);
      if (existente != null) {
        _logErro('Já existe uma Activity Policy para esta categoria.');
        return;
      }

      await repository.save(policy);

      _ultimaPolicyId = policy.id;

      _logSucesso('Activity Policy salva com Sucesso!');
      _logInfo('ID: ${policy.id}');
      _logInfo('Categoria ${policy.categoryId}');
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _buscarPolicyPorId() async {
    try {
      if (_ultimaPolicyId == null) {
        _logErro('Nenhuma Activity policy foi salva ainda.');
        return;
      }

      final repository = context.read<ActivityPolicyRepository>();

      final policy = await repository.findById(_ultimaPolicyId!);

      if (policy == null) {
        _logErro('Activity Policy não encontrada.');
        return;
      }
      _logSucesso('Activity Policy encontrada!');
      _logInfo('ID: ${policy.id}');
      _logInfo('Categoria: ${policy.categoryId}');
      _logInfo('Sessão: ${policy.targetSessionDuration} min');
      _logInfo('Diário: ${policy.targetDailyDuration} min');
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _buscarPolicyPorCategoria() async {
    try {
      if (_ultimaCategoriaId == null) {
        _logErro('Nenhuma categoria foi salva ainda.');
        return;
      }

      final repository = context.read<ActivityPolicyRepository>();

      final policy = await repository.findByCategory(_ultimaCategoriaId!);

      if (policy == null) {
        _logErro('Nenhuma Activity Policy encontrada para esta categoria.');
        return;
      }

      _logSucesso('Activity Policy encontrada pela categoria!');
      _logInfo('ID: ${policy.id}');
      _logInfo('Categoria: ${policy.categoryId}');
      _logInfo('Sessão: ${policy.targetSessionDuration} min');
      _logInfo('Diário: ${policy.targetDailyDuration} min');
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _atualizarPolicy() async {
    try {
      if (_ultimaPolicyId == null) {
        _logErro('Nenhuma activity police foi salva ainda.');
        return;
      }
      final repository = context.read<ActivityPolicyRepository>();

      final policy = await repository.findById(_ultimaPolicyId!);

      if (policy == null) {
        _logErro('Activity Policy nao encontrada.');
        return;
      }
      final policyExistente = policy;
      final policyAtualizada = ActivityPolicyModel(
        id: policyExistente.id,
        categoryId: policyExistente.categoryId,
        targetSessionDuration: 90,
        targetDailyDuration: 540,
        allowOvertime: false,
        autoClosePause: false,
        notificationsEnabled: true,
      );

      await repository.update(policyAtualizada);

      _logSucesso('Acitivity atualizada com sucesso!');
      _logInfo('ID: ${policyAtualizada.id}');
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _listarPolicies() async {
    try {
      final repository = context.read<ActivityPolicyRepository>();

      final policies = await repository.findAll();

      _logInfo('Encontradas ${policies.length} Activity Policies.');

      if (policies.isEmpty) {
        _logInfo('Nenhuma Activity Policy cadastrada');
        return;
      }

      for (final policy in policies) {
        _addLog(
          'ID: ${policy.id}\n'
          'Categoria: ${policy.categoryId}\n'
          'Sessão: ${policy.targetSessionDuration} min \n'
          'Diário: ${policy.targetDailyDuration} min \n'
          'Horas Extras: ${policy.allowOvertime}\n'
          'Auto close: ${policy.autoClosePause}\n'
          'Notificações: ${policy.notificationsEnabled}',
        );

        _addLog('------------------');
      }
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _salvarPausePolicy() async {
    try {
      if (_ultimaCategoriaId == null) {
        _logErro('Nenhuma categoria foi salva ainda.');
        return;
      }

      final repository = context.read<PausePolicyRepository>();

      final existentes = await repository.findByCategory(_ultimaCategoriaId!);

      final numero = existentes.length + 1;

      final policy = PausePolicyModel(
        id: const Uuid().v4(),
        categoryId: _ultimaCategoriaId!,
        name: 'Pause $numero',
        maxDuration: 60,
        warningBeforeEnd: 5,
        warningAfterExceeded: 5,
        autoClose: false,
        countAsWorkTime: false,
        isEnabled: true,
        sortOrder: 0,
        icon: '🍽️',
        color: null,
      );

      await repository.save(policy);

      _ultimaPausePolicyId = policy.id;

      _logSucesso('Pause Policy salva com sucesso!');
      _logInfo('ID: ${policy.id}');
      _logInfo('Nome: ${policy.name}');
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _buscarPausePolicyPorId() async {
    try {
      if (_ultimaPausePolicyId == null) {
        _logErro('Nenhuma Pause Policie foi salva ainda');
        return;
      }
      final repository = context.read<PausePolicyRepository>();

      final policy = await repository.findById(_ultimaPausePolicyId!);

      if (policy == null) {
        _logErro('Pause Policy não encontrada');
        return;
      }
      _logSucesso('Pause Police encontrada com sucesso!');
      _logInfo('ID: ${policy.id}');
      _logInfo('Categoria: ${policy.categoryId}');
      _logInfo('Name ${policy.name}');
      _logInfo('Maxima Duração: ${policy.maxDuration}');
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _buscarPausePoliciesPorCategoria() async {
    try {
      if (_ultimaCategoriaId == null) {
        _logErro('Nenhuma categoria foi salva ainda.');
        return;
      }
      final repository = context.read<PausePolicyRepository>();

      final policies = await repository.findByCategory(_ultimaCategoriaId!);
      if (policies.isEmpty) {
        _logErro('Nenhuma Pause Policy encontrada para esta categoria');
        return;
      }
      _logSucesso('${policies.length} Pause Policies encontradas!');

      for (final policy in policies) {
        _addLog(
          'ID: ${policy.id}\n'
          'Nome: ${policy.name}\n'
          'Categoria: ${policy.categoryId}\n'
          'Duração Maxima: ${policy.maxDuration} min\n'
          'Ordem: ${policy.sortOrder}',
        );
        _addLog('-----------------');
      }
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _atualizarPausePolicy() async {
    try {
      if (_ultimaPausePolicyId == null) {
        _logErro('Nenhuma Pause Policy foi salva ainda.');
        return;
      }

      final repository = context.read<PausePolicyRepository>();

      final policy = await repository.findById(_ultimaPausePolicyId!);

      if (policy == null) {
        _logErro('Pause Policy não encontrada.');
        return;
      }

      final policyExistente = policy;

      final policyAtualizada = PausePolicyModel(
        id: policyExistente.id,
        categoryId: policyExistente.categoryId,
        name: policyExistente.name,
        maxDuration: 90,
        warningBeforeEnd: 10,
        warningAfterExceeded: 10,
        autoClose: true,
        countAsWorkTime: true,
        isEnabled: true,
        sortOrder: policyExistente.sortOrder,
        icon: policyExistente.icon,
        color: policyExistente.color,
      );

      await repository.update(policyAtualizada);

      _logSucesso('Pause Policy atualizada com sucesso!');
      _logInfo('ID: ${policyAtualizada.id}');
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _listarPausePolicies() async {
    try {
      final repository = context.read<PausePolicyRepository>();

      final policies = await repository.findAll();

      _logInfo('Encontradas ${policies.length} Pause Policies.');

      if (policies.isEmpty) {
        _logInfo('Nenhuma Pause Policy cadastrada.');
        return;
      }

      for (final policy in policies) {
        _addLog(
          'ID: ${policy.id}\n'
          'Categoria: ${policy.categoryId}\n'
          'Nome: ${policy.name}\n'
          'Duração Máxima: ${policy.maxDuration} min\n'
          'Aviso Antes: ${policy.warningBeforeEnd} min\n'
          'Aviso Após: ${policy.warningAfterExceeded} min\n'
          'Auto Close: ${policy.autoClose}\n'
          'Conta como Trabalho: ${policy.countAsWorkTime}\n'
          'Habilitada: ${policy.isEnabled}\n'
          'Ordem: ${policy.sortOrder}\n'
          'Ícone: ${policy.icon ?? "-"}\n'
          'Cor: ${policy.color ?? "-"}',
        );

        _addLog('────────────────────────');
      }
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _salvarSession() async {
    try {
      if (_ultimaCategoriaId == null) {
        _logErro('Nenhuma categoria foi salva ainda.');
        return;
      }

      final repository = context.read<SessionRepository>();

      final session = SessionModel(
        id: const Uuid().v4(),
        categoryId: _ultimaCategoriaId!,
        startTime: DateTime.now(),
      );

      await repository.save(session);

      _ultimaSessionId = session.id;

      _logSucesso('Session salva com sucesso!');
      _logInfo('ID: ${session.id}');
      _logInfo('Categoria: ${session.categoryId}');
      _logInfo('Início: ${session.startTime}');
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _buscarSessionPorId() async {
    try {
      if (_ultimaSessionId == null) {
        _logErro('Nenhuma Session foi salva ainda.');
        return;
      }

      final repository = context.read<SessionRepository>();

      final session = await repository.findById(_ultimaSessionId!);

      if (session == null) {
        _logErro('Session não encontrada.');
        return;
      }

      _logSucesso('Session encontrada!');

      _logInfo('ID: ${session.id}');
      _logInfo('Categoria: ${session.categoryId}');
      _logInfo('Início: ${session.startTime}');
      _logInfo('Fim: ${session.endTime}');
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _buscarSessionAtiva() async {
    try {
      final repository = context.read<SessionRepository>();

      final session = await repository.findActive();

      if (session == null) {
        _logErro('Nenhuma Session ativa encontrada.');
        return;
      }

      _logSucesso('Session ativa encontrada!');

      _logInfo('ID: ${session.id}');
      _logInfo('Categoria: ${session.categoryId}');
      _logInfo('Início: ${session.startTime}');
      _logInfo('Fim: ${session.endTime}');
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _atualizarSession() async {
    try {
      if (_ultimaSessionId == null) {
        _logErro('Nenhuma Session foi salva ainda.');
        return;
      }

      final repository = context.read<SessionRepository>();

      final session = await repository.findById(_ultimaSessionId!);

      if (session == null) {
        _logErro('Session não encontrada.');
        return;
      }

      final sessionExistente = session;

      final sessionAtualizada = SessionModel(
        id: sessionExistente.id,
        categoryId: sessionExistente.categoryId,
        startTime: sessionExistente.startTime,
        endTime: DateTime.now(),
        pauses: sessionExistente.pauses,
      );

      await repository.update(sessionAtualizada);

      _logSucesso('Session atualizada com sucesso!');
      _logInfo('ID: ${sessionAtualizada.id}');
      _logInfo('Fim: ${sessionAtualizada.endTime}');
    } catch (e) {
      _logErro(e);
    }
  }

  Future<void> _listarSessions() async {
    try {
      final repository = context.read<SessionRepository>();

      final sessions = await repository.findAll();

      _logInfo('Encontradas ${sessions.length} Sessões.');

      if (sessions.isEmpty) {
        _logInfo('Nenhuma session cadastrada.');
        return;
      }

      for (final session in sessions) {
        _addLog(
          'ID: ${session.id}\n'
          'Categoria: ${session.categoryId}\n'
          'Data Inicio: ${session.startTime}\n'
          'Data Final: ${session.endTime}',
        );

        _addLog('────────────────────────');
      }
    } catch (e) {
      _logErro(e);
    }
  }

  Widget _buildCategoriasSection() {
    return ExpansionTile(
      initiallyExpanded: true,
      leading: const Icon(Icons.folder),
      title: const Text(
        '📂 Categorias',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      children: [
        ElevatedButton(
          onPressed: _salvarCategoria,
          child: const Text('Salvar Categoria'),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: _listarCategorias,
          child: const Text('Listar Categorias'),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: _buscarCategoria,
          child: const Text('Buscar Categoria'),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: _arquivarCategoria,
          child: const Text('Arquivar Categoria'),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildActivityPolicySection() {
    return ExpansionTile(
      initiallyExpanded: false,
      leading: const Icon(Icons.timer),
      title: const Text(
        'Activity Policies',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      children: [
        ElevatedButton(
          onPressed: _salvarActivityPolicy,
          child: const Text('Salvar Policy'),
        ),

        const SizedBox(height: 12),

        ElevatedButton(
          onPressed: _buscarPolicyPorId,
          child: const Text('Buscar por ID'),
        ),

        const SizedBox(height: 12),

        ElevatedButton(
          onPressed: _buscarPolicyPorCategoria,
          child: const Text('Buscar por Categoria'),
        ),

        const SizedBox(height: 12),

        ElevatedButton(
          onPressed: _atualizarPolicy,
          child: const Text('Atualizar Policy'),
        ),

        const SizedBox(height: 12),

        ElevatedButton(
          onPressed: _listarPolicies,
          child: const Text('Listar Policies'),
        ),

        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildPausePolicySection() {
    return ExpansionTile(
      initiallyExpanded: false,
      leading: const Icon(Icons.timer),
      title: const Text(
        'Pause Policies',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      children: [
        ElevatedButton(
          onPressed: _salvarPausePolicy,
          child: const Text('Salvar Pause Policy'),
        ),

        const SizedBox(height: 12),

        ElevatedButton(
          onPressed: _buscarPausePolicyPorId,
          child: const Text('Buscar por ID'),
        ),

        const SizedBox(height: 12),

        ElevatedButton(
          onPressed: _buscarPausePoliciesPorCategoria,
          child: const Text('Buscar por Categoria'),
        ),

        const SizedBox(height: 12),

        ElevatedButton(
          onPressed: _atualizarPausePolicy,
          child: const Text('Atualizar Pause Policy'),
        ),

        const SizedBox(height: 12),

        ElevatedButton(
          onPressed: _listarPausePolicies,
          child: const Text('Listar Pause Policies'),
        ),

        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildSession() {
    return ExpansionTile(
      initiallyExpanded: false,
      leading: const Icon(Icons.timer),
      title: const Text(
        'Sessões',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      children: [
        ElevatedButton(
          onPressed: _salvarSession,
          child: const Text('Salvar Sessão'),
        ),

        const SizedBox(height: 12),

        ElevatedButton(
          onPressed: _buscarSessionPorId,
          child: const Text('Buscar por ID'),
        ),

        const SizedBox(height: 12),

        ElevatedButton(
          onPressed: _buscarSessionAtiva,
          child: const Text('Buscar por Sessão Ativa'),
        ),

        const SizedBox(height: 12),

        ElevatedButton(
          onPressed: _atualizarSession,
          child: const Text('Atualizar Sessão'),
        ),

        const SizedBox(height: 12),

        ElevatedButton(
          onPressed: _listarSessions,
          child: const Text('Listar Sessões'),
        ),

        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildLogsHeader() {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Logs',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),

        TextButton.icon(
          onPressed: logs.isEmpty
              ? null
              : () {
                  setState(() {
                    logs.clear();
                  });
                },
          icon: const Icon(Icons.delete_outline),
          label: const Text('Limpar'),
        ),
      ],
    );
  }

  Widget _buildLogs() {
    return Expanded(
      child: ListView.builder(
        itemCount: logs.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.bug_report),
            title: Text(logs[index]),
          );
        },
      ),
    );
  }

  @override // 👇 E aqui entra o initState()
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🧪 Database Debug')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildCategoriasSection(),

            const SizedBox(height: 24),

            _buildActivityPolicySection(),

            const SizedBox(height: 24),

            _buildPausePolicySection(),

            const SizedBox(height: 24),

            _buildSession(),

            const SizedBox(height: 24),

            _buildLogsHeader(),

            const Divider(),

            _buildLogs(),
          ],
        ),
      ),
    );
  }
}
