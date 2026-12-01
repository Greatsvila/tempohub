class PausePolicyModel {
  final String id;

  /// Categoria dona desta política
  final String categoryId;

  /// Nome da pausa
  final String name;

  /// Duração máxima em minutos
  /// 0 = sem limite
  final int maxDuration;

  /// Avisar X minutos antes do término
  /// 0 = desativado
  final int warningBeforeEnd;

  /// Avisar X minutos após exceder
  /// 0 = desativado
  final int warningAfterExceeded;

  /// Encerrar automaticamente
  final bool autoClose;

  /// Conta como tempo trabalhado
  final bool countAsWorkTime;

  final bool isEnabled;

  final int sortOrder;

  /// Ícone personalizado
  final String? icon;

  /// Cor personalizada
  final int? color;

  const PausePolicyModel({
    required this.id,
    required this.categoryId,
    required this.name,
    this.maxDuration = 0,
    this.warningBeforeEnd = 0,
    this.warningAfterExceeded = 0,
    this.autoClose = false,
    this.countAsWorkTime = true,
    this.isEnabled = true,
    this.sortOrder = 0,
    this.icon,
    this.color,
  });
}
