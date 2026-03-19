import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:finance_ai/core/theme/app_colors.dart';

/// Cores fixas por categoria (vermelho, azul, amarelo, roxo, etc).
const Map<String, Color> _categoryColors = {
  'Alimentação': Color(0xFFEF4444),
  'Compras': Color(0xFF3B82F6),
  'Financeiro': Color(0xFF8B5CF6),
  'Investimento': Color(0xFF10B981),
  'Moradia': Color(0xFFF59E0B),
  'Outros': Color(0xFF94A3B8),
  'Saúde': Color(0xFFEC4899),
  'Serviços': Color(0xFF06B6D4),
  'Transferência Pessoal': Color(0xFF6366F1),
  'Transporte': Color(0xFFF97316),
  'Utilidades': Color(0xFF14B8A6),
  'Educação': Color(0xFF0EA5E9),
  'Lazer': Color(0xFF84CC16),
  'Salário': Color(0xFF22C55E),
};

const List<Color> _fallbackPalette = [
  Color(0xFFEF4444),
  Color(0xFF3B82F6),
  Color(0xFFF59E0B),
  Color(0xFF8B5CF6),
  Color(0xFF10B981),
  Color(0xFFEC4899),
  Color(0xFF06B6D4),
  Color(0xFF6366F1),
  Color(0xFFF97316),
  Color(0xFF14B8A6),
  Color(0xFF0EA5E9),
  Color(0xFF84CC16),
  Color(0xFF22C55E),
  Color(0xFF94A3B8),
  Color(0xFFA855F7),
  Color(0xFFE11D48),
];

class SpendingChart extends StatefulWidget {
  final Map<String, double> categoryData;
  final NumberFormat? currencyFormat;

  const SpendingChart({
    super.key,
    required this.categoryData,
    this.currencyFormat,
  });

  @override
  State<SpendingChart> createState() => _SpendingChartState();
}

class _SpendingChartState extends State<SpendingChart>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  /// Delay entre cada segmento (efeito leque).
  static const double _staggerDelay = 0.06;
  /// Duração de cada segmento.
  static const double _segmentDuration = 0.35;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1400),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _controller.forward();
  }

  @override
  void didUpdateWidget(SpendingChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.categoryData != widget.categoryData) {
      _controller.reset();
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  static Color _getColorForCategory(String category, int index) {
    return _categoryColors[category] ??
        _fallbackPalette[index % _fallbackPalette.length];
  }

  /// Progresso do segmento i para efeito leque (segmentos em sequência).
  double _segmentProgress(int index) {
    final start = index * _staggerDelay;
    final end = start + _segmentDuration;
    if (_animation.value <= start) return 0;
    if (_animation.value >= end) return 1;
    return ((_animation.value - start) / _segmentDuration).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.categoryData.isEmpty) {
      return const Center(
        child: Text('Sem dados para exibir'),
      );
    }
    final format = widget.currencyFormat ??
        NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
    final total = widget.categoryData.values.fold(0.0, (a, b) => a + b);
    final entries = widget.categoryData.entries.toList();
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 400;
        final chartSize = isNarrow ? 180.0 : 220.0;
        final chartRadius = isNarrow ? 55.0 : 70.0;
        final centerRadius = isNarrow ? 42.0 : 55.0;
        return AnimatedBuilder(
          animation: _animation,
          builder: (context, _) {
            final chart = SizedBox(
              width: chartSize,
              height: chartSize,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PieChart(
                    PieChartData(
                      sections: entries.asMap().entries.map((e) {
                        final i = e.key;
                        final d = e.value;
                        final p = _segmentProgress(i);
                        final v = d.value * p;
                        return PieChartSectionData(
                          value: v > 0 ? v : 0.001,
                          color: _getColorForCategory(d.key, i),
                          showTitle: false,
                          radius: chartRadius,
                        );
                      }).toList(),
                      sectionsSpace: 2,
                      centerSpaceRadius: centerRadius,
                    ),
                    duration: Duration.zero,
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'TOTAL',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        format.format(total),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: Theme.of(context).brightness == Brightness.dark
                                  ? Colors.white
                                  : const Color(0xFF1E293B),
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            );
            final legend = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: entries.asMap().entries.map((e) {
                final i = e.key;
                final d = e.value;
                final pct = total > 0 ? (d.value / total) * 100 : 0.0;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: _getColorForCategory(d.key, i),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          d.key,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            format.format(d.value),
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          Text(
                            '${pct.toStringAsFixed(0)}%',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }).toList(),
            );
            return isNarrow
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      chart,
                      const SizedBox(height: 24),
                      legend,
                    ],
                  )
                : Row(
                    children: [
                      chart,
                      const SizedBox(width: 24),
                      Expanded(child: legend),
                    ],
                  );
          },
        );
      },
    );
  }
}
