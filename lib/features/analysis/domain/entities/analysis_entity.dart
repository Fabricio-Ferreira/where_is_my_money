import 'package:equatable/equatable.dart';

class AnalysisEntity extends Equatable {
  final String id;
  final String uploadId;
  final String userId;
  final Map<String, dynamic> summary;
  final List<Map<String, dynamic>> insights;
  final double totalIncome;
  final double totalExpense;
  final DateTime createdAt;

  const AnalysisEntity({
    required this.id,
    required this.uploadId,
    required this.userId,
    required this.summary,
    required this.insights,
    required this.totalIncome,
    required this.totalExpense,
    required this.createdAt,
  });

  double get balance => totalIncome - totalExpense;

  Map<String, double> get categoryBreakdown {
    if (!summary.containsKey('categories')) return {};

    final categories =
        summary['categories'] as Map<String, dynamic>;
    final labels =
        summary['category_labels'] as Map<String, dynamic>?;

    return categories.map(
      (key, value) {
        final label = labels?[key] as String? ?? _fallbackLabel(key);
        return MapEntry(label, (value as num).toDouble());
      },
    );
  }

  static const Map<String, String> _defaultLabels = {
    'alimentacao': 'Alimentação',
    'transporte': 'Transporte',
    'moradia': 'Moradia',
    'saude': 'Saúde',
    'educacao': 'Educação',
    'lazer': 'Lazer',
    'compras': 'Compras',
    'servicos': 'Serviços',
    'transferencia_pessoal': 'Transferência Pessoal',
    'salario': 'Salário',
    'investimento': 'Investimento',
    'financeiro': 'Financeiro',
    'utilidades': 'Utilidades',
    'outros': 'Outros',
  };

  static String _fallbackLabel(String key) =>
      _defaultLabels[key] ??
      key[0].toUpperCase() + key.substring(1);

  @override
  List<Object?> get props => [
        id,
        uploadId,
        userId,
        totalIncome,
        totalExpense,
        createdAt,
      ];
}
