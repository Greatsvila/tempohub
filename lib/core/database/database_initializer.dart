import 'package:tempohub/features/categories/models/category_model.dart';
import 'package:tempohub/features/categories/repositories/category_repository.dart';
import 'package:tempohub/features/activity_policies/repositories/activity_policy_repository.dart';
import 'package:tempohub/features/pause_policies/repositories/pause_policy_repository.dart';
import 'package:tempohub/features/pause_policies/models/pause_policy_model.dart';
import 'package:uuid/uuid.dart';

class DatabaseInitializer {
  final CategoryRepository categoryRepository;
  final ActivityPolicyRepository activityPolicyRepository;
  final PausePolicyRepository pausePolicyRepository;

  DatabaseInitializer(
    this.categoryRepository,
    this.activityPolicyRepository,
    this.pausePolicyRepository,
  );

  Future<void> initialize() async {
    var categories = await categoryRepository.findAll();

    if (categories.isEmpty) {
      await _createDefaultCategories();

      categories = await categoryRepository.findAll();
    }

    final trabalho = categories.firstWhere((c) => c.name == 'Trabalho');
    final existing = await pausePolicyRepository.findByCategory(trabalho.id);

    if (existing.isEmpty) {
      await _createDefaultPausePolicies(categories);
    }
  }

  Future<void> _createDefaultPausePolicies(
    List<CategoryModel> categories,
  ) async {
    final trabalho = categories.firstWhere((c) => c.name == 'Trabalho');

    final existentes = await pausePolicyRepository.findByCategory(trabalho.id);

    if (existentes.isNotEmpty) {
      return;
    }

    final policies = [
      PausePolicyModel(
        id: const Uuid().v4(),
        categoryId: trabalho.id,
        name: 'Café',
        maxDuration: 15,
        warningBeforeEnd: 2,
        warningAfterExceeded: 5,
        countAsWorkTime: false,
        sortOrder: 1,
        icon: '☕',
      ),
      PausePolicyModel(
        id: const Uuid().v4(),
        categoryId: trabalho.id,
        name: 'Almoço',
        maxDuration: 60,
        warningBeforeEnd: 5,
        warningAfterExceeded: 10,
        countAsWorkTime: false,
        sortOrder: 2,
        icon: '🍽',
      ),
      PausePolicyModel(
        id: const Uuid().v4(),
        categoryId: trabalho.id,
        name: 'Banheiro',
        maxDuration: 10,
        warningBeforeEnd: 2,
        warningAfterExceeded: 5,
        countAsWorkTime: false,
        sortOrder: 3,
        icon: '🚻',
      ),
    ];

    for (final policy in policies) {
      await pausePolicyRepository.save(policy);
    }
  }

  Future<void> _createDefaultCategories() async {
    const uuid = Uuid();

    final categories = [
      CategoryModel(
        id: uuid.v4(),
        name: 'Trabalho',
        icon: '💼',
        countForWorkHours: true,
        isDefault: true,
      ),

      CategoryModel(
        id: uuid.v4(),
        name: 'Estudo',
        icon: '📚',
        countForWorkHours: false,
        isDefault: true,
      ),

      CategoryModel(
        id: uuid.v4(),
        name: 'Academia',
        icon: '🏋️',
        countForWorkHours: false,
        isDefault: true,
      ),

      CategoryModel(
        id: uuid.v4(),
        name: 'Projeto',
        icon: '🚀',
        countForWorkHours: false,
        isDefault: false,
      ),
    ];

    for (final category in categories) {
      await categoryRepository.save(category);
    }
  }
}
