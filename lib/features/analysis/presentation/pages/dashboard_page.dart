import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:finance_ai/core/di/injection.dart';
import 'package:finance_ai/core/theme/app_colors.dart';
import 'package:finance_ai/core/widgets/app_header.dart';
import 'package:finance_ai/features/upload/presentation/pages/upload_page.dart';
import 'package:finance_ai/features/analysis/presentation/bloc/analysis_bloc.dart';
import 'package:finance_ai/features/analysis/presentation/bloc/analysis_event.dart';
import 'package:finance_ai/features/analysis/presentation/bloc/analysis_state.dart';
import 'package:finance_ai/features/analysis/presentation/widgets/insight_card.dart';
import 'package:finance_ai/features/analysis/presentation/widgets/spending_chart.dart';
import 'package:finance_ai/features/analysis/presentation/widgets/summary_card.dart';

class DashboardPage extends StatelessWidget {
  final String? analysisId;
  final String? uploadId;

  const DashboardPage({super.key, this.analysisId, this.uploadId})
    : assert(
        (analysisId != null) != (uploadId != null),
        'Provide either analysisId or uploadId.',
      );

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(
      locale: 'pt_BR',
      symbol: 'R\$',
    );
    return BlocProvider(
      create: (_) {
        final AnalysisBloc analysisBloc = getIt<AnalysisBloc>();
        final AnalysisEvent initialEvent = uploadId != null
            ? AnalysisEvent.runAnalysis(uploadId!)
            : AnalysisEvent.loadAnalysis(analysisId!);
        analysisBloc.add(initialEvent);
        return analysisBloc;
      },
      child: Scaffold(
        body: Column(
          children: [
            AppHeader(
              userName: 'Usuário',
              showSearchBar: true,
              showUploadButton: true,
              onUploadTap: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute<void>(
                    builder: (_) => const UploadPage(),
                  ),
                );
              },
              onProfileTap: () {},
            ),
            Expanded(
              child: BlocBuilder<AnalysisBloc, AnalysisState>(
                builder: (context, state) {
                  return state.maybeMap(
                    loading: (_) =>
                        const Center(child: CircularProgressIndicator()),
                    analyzing: (_) => Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CircularProgressIndicator(
                            color: AppColors.primary,
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'Analisando seu extrato com IA...',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Isso pode levar alguns segundos',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    loaded: (s) => _AnalysisContent(
                      analysis: s.analysis,
                      currencyFormat: currencyFormat,
                    ),
                    error: (e) => Center(
                      child: SelectableText.rich(
                        TextSpan(
                          text: 'Erro: ${e.failure.message}',
                          style: const TextStyle(color: AppColors.error),
                        ),
                        style: const TextStyle(color: AppColors.error),
                      ),
                    ),
                    orElse: () => const SizedBox.shrink(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnalysisContent extends StatelessWidget {
  final dynamic analysis;
  final NumberFormat currencyFormat;

  const _AnalysisContent({
    required this.analysis,
    required this.currencyFormat,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final padding = width > 600 ? 24.0 : 16.0;
    return SingleChildScrollView(
      padding: EdgeInsets.all(padding),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: width > 600 ? 24 : 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 600;
                  return isWide
                      ? Row(
                          children: [
                            Expanded(
                              child: SummaryCard(
                                label: 'Total Outflow',
                                value: currencyFormat.format(analysis.totalExpense),
                                variationBadge: null,
                                subtext: null,
                              ),
                            ),
                            SizedBox(width: width > 600 ? 24 : 16),
                            Expanded(
                              child: SummaryCard(
                                label: 'Total Inflow',
                                value: currencyFormat.format(analysis.totalIncome),
                                variationBadge: null,
                                subtext: null,
                              ),
                            ),
                            SizedBox(width: width > 600 ? 24 : 16),
                            Expanded(
                              child: SummaryCard(
                                label: 'NET BALANCE',
                                value: currencyFormat.format(analysis.balance),
                                isHighlighted: true,
                                subtext: 'Updated via AI',
                              ),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            SummaryCard(
                              label: 'Total Outflow',
                              value: currencyFormat.format(analysis.totalExpense),
                            ),
                            const SizedBox(height: 16),
                            SummaryCard(
                              label: 'Total Inflow',
                              value: currencyFormat.format(analysis.totalIncome),
                            ),
                            const SizedBox(height: 16),
                            SummaryCard(
                              label: 'NET BALANCE',
                              value: currencyFormat.format(analysis.balance),
                              isHighlighted: true,
                              subtext: 'Updated via AI',
                            ),
                          ],
                        );
                },
              ),
              const SizedBox(height: 48),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 700;
                  return isWide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: _SmartInsightsSection(
                                insights: analysis.insights,
                              ),
                            ),
                            const SizedBox(width: 32),
                            Expanded(
                              child: _SpendingAnalysisSection(
                                categoryData: analysis.categoryBreakdown,
                                currencyFormat: currencyFormat,
                              ),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            _SmartInsightsSection(
                              insights: analysis.insights,
                            ),
                            const SizedBox(height: 32),
                            _SpendingAnalysisSection(
                              categoryData: analysis.categoryBreakdown,
                              currencyFormat: currencyFormat,
                            ),
                          ],
                        );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SmartInsightsSection extends StatelessWidget {
  final List<Map<String, dynamic>> insights;

  const _SmartInsightsSection({required this.insights});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  Icons.auto_awesome,
                  size: 24,
                  color: AppColors.accent,
                ),
                const SizedBox(width: 8),
                Text(
                  'Smart Insights',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ],
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'View all',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        ...insights.asMap().entries.map((entry) {
          final index = entry.key;
          final insight = entry.value;
          final tag = index % 3 == 0
              ? InsightTag.warning
              : index % 3 == 1
                  ? InsightTag.optimization
                  : InsightTag.info;
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: InsightCard(
              title: insight['title'] as String? ?? 'Insight',
              description: insight['description'] as String? ?? '',
              tag: tag,
            ),
          );
        }),
      ],
    );
  }
}

class _SpendingAnalysisSection extends StatelessWidget {
  final Map<String, double> categoryData;
  final NumberFormat currencyFormat;

  const _SpendingAnalysisSection({
    required this.categoryData,
    required this.currencyFormat,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Spending Analysis',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final pad = constraints.maxWidth > 400 ? 32.0 : 16.0;
            return Container(
              padding: EdgeInsets.all(pad),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark
                      ? const Color(0xFF334155)
                      : const Color(0xFFF1F5F9),
                ),
              ),
              child: SpendingChart(
                categoryData: categoryData,
                currencyFormat: currencyFormat,
              ),
            );
          },
        ),
      ],
    );
  }
}
