import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import 'package:tempohub/features/pause_policies/controllers/pause_policy_controller.dart';
import 'package:tempohub/features/pause_policies/models/pause_policy_model.dart';

class PausePolicyFormView extends StatefulWidget {
  final String categoryId;
  final PausePolicyModel? policy;

  const PausePolicyFormView({super.key, required this.categoryId, this.policy});

  @override
  State<PausePolicyFormView> createState() => _PausePolicyFormViewState();
}

class _PausePolicyFormViewState extends State<PausePolicyFormView> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _iconController;

  // Duração máxima
  late final TextEditingController _maxHoursController;
  late final TextEditingController _maxMinutesController;

  // Aviso antes
  late final TextEditingController _warningBeforeHoursController;
  late final TextEditingController _warningBeforeMinutesController;

  // Aviso depois
  late final TextEditingController _warningAfterHoursController;
  late final TextEditingController _warningAfterMinutesController;

  bool _autoClose = false;
  bool _countAsWorkTime = true;
  bool _isEnabled = true;
  bool _saving = false;

  bool get isEditing => widget.policy != null;

  // ============================================================
  // CONVERSÃO
  // ============================================================

  int _getDurationInMinutes(
    TextEditingController hoursController,
    TextEditingController minutesController,
  ) {
    final hours = int.tryParse(hoursController.text.trim()) ?? 0;

    final minutes = int.tryParse(minutesController.text.trim()) ?? 0;

    return (hours * 60) + minutes;
  }

  // ============================================================
  // VALIDAÇÃO
  // ============================================================

  String? _validateHours(String? value) {
    final text = value?.trim() ?? '';

    // Campo vazio é permitido.
    if (text.isEmpty) {
      return null;
    }

    final hours = int.tryParse(text);

    if (hours == null) {
      return 'Inválido';
    }

    if (hours < 0) {
      return 'Inválido';
    }

    return null;
  }

  String? _validateMinutes(String? value) {
    final text = value?.trim() ?? '';

    // Campo vazio é permitido.
    if (text.isEmpty) {
      return null;
    }

    final minutes = int.tryParse(text);

    if (minutes == null) {
      return 'Inválido';
    }

    if (minutes < 0 || minutes > 59) {
      return 'Use 0 a 59';
    }

    return null;
  }

  // ============================================================
  // FORMATAÇÃO PARA EDIÇÃO
  // ============================================================

  void _setDurationControllers(
    int totalMinutes,
    TextEditingController hoursController,
    TextEditingController minutesController,
  ) {
    if (totalMinutes <= 0) {
      hoursController.text = '';
      minutesController.text = '';
      return;
    }

    final hours = totalMinutes ~/ 60;
    final minutes = totalMinutes % 60;

    // Se não houver horas, deixamos vazio.
    // Assim 10 minutos aparece como:
    // [ ] h [10] min
    hoursController.text = hours > 0 ? hours.toString() : '';

    // Se não houver minutos, deixamos vazio.
    // Assim 1 hora aparece como:
    // [1] h [ ] min
    minutesController.text = minutes > 0 ? minutes.toString() : '';
  }

  // ============================================================
  // AUTO CLOSE
  // ============================================================

  void _toggleAutoClose(bool value) {
    setState(() {
      _autoClose = value;

      if (value) {
        _warningAfterHoursController.text = '';
        _warningAfterMinutesController.text = '';
      }
    });
  }

  // ============================================================
  // INIT
  // ============================================================

  @override
  void initState() {
    super.initState();

    final policy = widget.policy;

    _nameController = TextEditingController(text: policy?.name ?? '');

    _iconController = TextEditingController(text: policy?.icon ?? '');

    _maxHoursController = TextEditingController();
    _maxMinutesController = TextEditingController();

    _warningBeforeHoursController = TextEditingController();
    _warningBeforeMinutesController = TextEditingController();

    _warningAfterHoursController = TextEditingController();
    _warningAfterMinutesController = TextEditingController();

    if (policy != null) {
      _setDurationControllers(
        policy.maxDuration,
        _maxHoursController,
        _maxMinutesController,
      );

      _setDurationControllers(
        policy.warningBeforeEnd,
        _warningBeforeHoursController,
        _warningBeforeMinutesController,
      );

      _setDurationControllers(
        policy.warningAfterExceeded,
        _warningAfterHoursController,
        _warningAfterMinutesController,
      );
    }

    _autoClose = policy?.autoClose ?? false;
    _countAsWorkTime = policy?.countAsWorkTime ?? true;
    _isEnabled = policy?.isEnabled ?? true;
  }

  // ============================================================
  // DISPOSE
  // ============================================================

  @override
  void dispose() {
    _nameController.dispose();
    _iconController.dispose();

    _maxHoursController.dispose();
    _maxMinutesController.dispose();

    _warningBeforeHoursController.dispose();
    _warningBeforeMinutesController.dispose();

    _warningAfterHoursController.dispose();
    _warningAfterMinutesController.dispose();

    super.dispose();
  }

  // ============================================================
  // SAVE
  // ============================================================

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _saving = true;
    });

    final controller = context.read<PausePolicyController>();

    final maxDuration = _getDurationInMinutes(
      _maxHoursController,
      _maxMinutesController,
    );

    final warningBefore = _getDurationInMinutes(
      _warningBeforeHoursController,
      _warningBeforeMinutesController,
    );

    final warningAfter = _autoClose
        ? 0
        : _getDurationInMinutes(
            _warningAfterHoursController,
            _warningAfterMinutesController,
          );

    final policy = PausePolicyModel(
      id: widget.policy?.id ?? const Uuid().v4(),
      categoryId: widget.categoryId,
      name: _nameController.text.trim(),

      maxDuration: maxDuration,
      warningBeforeEnd: warningBefore,
      warningAfterExceeded: warningAfter,

      autoClose: _autoClose,
      countAsWorkTime: _countAsWorkTime,
      isEnabled: _isEnabled,

      sortOrder: widget.policy?.sortOrder ?? 0,

      icon: _iconController.text.trim().isEmpty
          ? null
          : _iconController.text.trim(),

      color: widget.policy?.color,
    );

    try {
      if (isEditing) {
        await controller.updatePolicy(policy);
      } else {
        await controller.savePolicy(policy);
      }

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Erro ao salvar pausa: $e')));
    } finally {
      if (mounted) {
        setState(() {
          _saving = false;
        });
      }
    }
  }

  // ============================================================
  // CAMPO DE DURAÇÃO
  // ============================================================

  Widget _buildDurationFields({
    required String hoursLabel,
    required String minutesLabel,
    required TextEditingController hoursController,
    required TextEditingController minutesController,
  }) {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            controller: hoursController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: hoursLabel,
              hintText: '0',
              suffixText: 'h',
              border: const OutlineInputBorder(),
            ),
            validator: _validateHours,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: TextFormField(
            controller: minutesController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: minutesLabel,
              hintText: '0',
              suffixText: 'min',
              border: const OutlineInputBorder(),
            ),
            validator: _validateMinutes,
          ),
        ),
      ],
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Editar pausa' : 'Nova pausa')),

      body: Form(
        key: _formKey,

        child: ListView(
          padding: const EdgeInsets.all(16),

          children: [
            // ==================================================
            // NOME
            // ==================================================
            TextFormField(
              controller: _nameController,

              decoration: const InputDecoration(
                labelText: 'Nome da pausa',
                hintText: 'Ex.: Café',
                border: OutlineInputBorder(),
              ),

              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Informe o nome da pausa';
                }

                return null;
              },
            ),

            const SizedBox(height: 16),

            // ==================================================
            // ÍCONE
            // ==================================================
            TextFormField(
              controller: _iconController,

              decoration: const InputDecoration(
                labelText: 'Ícone',
                hintText: 'Ex.: ☕',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 24),

            // ==================================================
            // DURAÇÃO
            // ==================================================
            const Text(
              'Duração',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            _buildDurationFields(
              hoursLabel: 'Horas',
              minutesLabel: 'Minutos',
              hoursController: _maxHoursController,
              minutesController: _maxMinutesController,
            ),

            const SizedBox(height: 8),

            const Text(
              'Deixe os dois campos vazios para não definir limite.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),

            const SizedBox(height: 24),

            // ==================================================
            // AVISOS
            // ==================================================
            const Text(
              'Avisos',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            const Text(
              'Avisar antes do término',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),

            const SizedBox(height: 8),

            _buildDurationFields(
              hoursLabel: 'Horas',
              minutesLabel: 'Minutos',
              hoursController: _warningBeforeHoursController,
              minutesController: _warningBeforeMinutesController,
            ),

            const SizedBox(height: 8),

            const Text(
              'Deixe os dois campos vazios para desativar.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),

            const SizedBox(height: 20),

            const Text(
              'Avisar após exceder',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),

            const SizedBox(height: 8),

            _buildDurationFields(
              hoursLabel: 'Horas',
              minutesLabel: 'Minutos',
              hoursController: _warningAfterHoursController,
              minutesController: _warningAfterMinutesController,
            ),

            const SizedBox(height: 8),

            Text(
              _autoClose
                  ? 'Indisponível quando o encerramento automático estiver ativado.'
                  : 'Deixe os dois campos vazios para desativar.',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),

            const SizedBox(height: 24),

            // ==================================================
            // COMPORTAMENTO
            // ==================================================
            const Text(
              'Comportamento',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            SwitchListTile(
              contentPadding: EdgeInsets.zero,

              title: const Text('Encerrar automaticamente'),

              subtitle: const Text('Encerra a pausa quando atingir o limite.'),

              value: _autoClose,

              onChanged: _toggleAutoClose,
            ),

            SwitchListTile(
              contentPadding: EdgeInsets.zero,

              title: const Text('Conta como tempo trabalhado'),

              subtitle: const Text(
                'O tempo desta pausa será considerado produtivo.',
              ),

              value: _countAsWorkTime,

              onChanged: (value) {
                setState(() {
                  _countAsWorkTime = value;
                });
              },
            ),

            SwitchListTile(
              contentPadding: EdgeInsets.zero,

              title: const Text('Pausa ativa'),

              value: _isEnabled,

              onChanged: (value) {
                setState(() {
                  _isEnabled = value;
                });
              },
            ),

            const SizedBox(height: 24),

            // ==================================================
            // SALVAR
            // ==================================================
            SizedBox(
              height: 50,

              child: FilledButton.icon(
                onPressed: _saving ? null : _save,

                icon: _saving
                    ? const SizedBox(
                        width: 20,
                        height: 20,

                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save),

                label: Text(_saving ? 'Salvando...' : 'Salvar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
