import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import 'package:tempohub/features/categories/controllers/category_controller.dart';
import 'package:tempohub/features/categories/models/category_model.dart';

class CategoryFormView extends StatefulWidget {
  final CategoryModel? category;
  final bool archived;

  const CategoryFormView({super.key, this.category, this.archived = false});

  bool get isEditing => category != null;

  @override
  State<CategoryFormView> createState() => _CategoryFormViewState();
}

class _CategoryFormViewState extends State<CategoryFormView> {
  late final TextEditingController _nameController;
  late final TextEditingController _iconController;

  bool _countForWorkHours = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();

    final category = widget.category;

    _nameController = TextEditingController(text: category?.name ?? '');

    _iconController = TextEditingController(text: category?.icon ?? '📌');

    _countForWorkHours = category?.countForWorkHours ?? false;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _iconController.dispose();

    super.dispose();
  }

  Future<void> _save() async {
    final name = _nameController.text.trim();
    final icon = _iconController.text.trim();

    if (name.isEmpty) {
      _showMessage('Digite o nome da categoria.');
      return;
    }

    if (icon.isEmpty) {
      _showMessage('Digite um ícone para a categoria.');
      return;
    }

    setState(() {
      _saving = true;
    });

    try {
      final controller = context.read<CategoryController>();

      if (widget.category == null) {
        final category = CategoryModel(
          id: const Uuid().v4(),
          name: name,
          icon: icon,
          countForWorkHours: _countForWorkHours,
        );

        await controller.saveCategory(category);
      } else {
        final updatedCategory = CategoryModel(
          id: widget.category!.id,
          name: name,
          icon: icon,
          countForWorkHours: _countForWorkHours,
          isDefault: widget.category!.isDefault,
          isArchived: widget.category!.isArchived,
          sortOrder: widget.category!.sortOrder,
        );

        await controller.updateCategory(updatedCategory);
      }

      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        _showMessage('Não foi possível salvar a categoria.\n$e');
      }
    } finally {
      if (mounted) {
        setState(() {
          _saving = false;
        });
      }
    }
  }

  Future<void> _archive() async {
    final category = widget.category;

    if (category == null) return;

    final categoryController = context.read<CategoryController>();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Arquivar categoria?'),
          content: Text(
            'A categoria "${category.name}" será arquivada e não aparecerá mais nas listas.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Arquivar'),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;

    setState(() {
      _saving = true;
    });

    try {
      await categoryController.archiveCategory(category);

      if (!mounted) return;

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Erro ao arquivar categoria: $e')));
    } finally {
      if (mounted) {
        setState(() {
          _saving = false;
        });
      }
    }
  }

  Future<void> _unarchive() async {
    final category = widget.category;

    if (category == null) return;

    setState(() {
      _saving = true;
    });

    try {
      await context.read<CategoryController>().unarchiveCategory(category.id);

      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        _showMessage('Não foi possível desarquivar a categoria.\n$e');
      }
    } finally {
      if (mounted) {
        setState(() {
          _saving = false;
        });
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.category != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar categoria' : 'Nova categoria'),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Ícone',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 8),

          TextField(
            controller: _iconController,
            maxLength: 2,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 32),
            decoration: const InputDecoration(
              hintText: '💼',
              border: OutlineInputBorder(),
              counterText: '',
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Nome',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 8),

          TextField(
            controller: _nameController,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              hintText: 'Ex.: Trabalho',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 24),

          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Conta para horas trabalhadas'),
            subtitle: const Text(
              'Inclui o tempo desta categoria no cálculo das horas de trabalho.',
            ),
            value: _countForWorkHours,
            onChanged: _saving
                ? null
                : (value) {
                    setState(() {
                      _countForWorkHours = value;
                    });
                  },
          ),

          const SizedBox(height: 32),

          FilledButton.icon(
            onPressed: _saving ? null : _save,
            icon: _saving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.save),
            label: Text(_saving ? 'Salvando...' : 'Salvar'),
          ),

          if (isEditing && !widget.category!.isDefault) ...[
            const SizedBox(height: 12),

            if (widget.archived)
              OutlinedButton.icon(
                onPressed: _saving ? null : _unarchive,
                icon: const Icon(Icons.unarchive_outlined),
                label: const Text('Desarquivar categoria'),
              )
            else
              OutlinedButton.icon(
                onPressed: _saving ? null : _archive,
                icon: const Icon(Icons.archive_outlined),
                label: const Text('Arquivar categoria'),
              ),
          ],
        ],
      ),
    );
  }
}
