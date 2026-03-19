import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:finance_ai/core/di/injection.dart';
import 'package:finance_ai/core/theme/app_colors.dart';
import 'package:finance_ai/core/widgets/app_header.dart';
import 'package:finance_ai/features/analysis/presentation/bloc/analysis_bloc.dart';
import 'package:finance_ai/features/analysis/presentation/bloc/analysis_event.dart';
import 'package:finance_ai/features/analysis/presentation/bloc/analysis_state.dart';
import 'package:finance_ai/features/analysis/presentation/pages/dashboard_page.dart';
import 'package:finance_ai/features/upload/presentation/pages/upload_page.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AnalysisBloc>()
        ..add(const AnalysisEvent.loadHistory()),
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
              child:
                  BlocBuilder<AnalysisBloc, AnalysisState>(
                builder: (context, state) {
                  return state.maybeMap(
                    loading: (_) => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    historyLoaded: (s) {
                      if (s.analyses.isEmpty) {
                        return _EmptyHistoryView();
                      }
                      return _HistoryListView(
                        analyses: s.analyses,
                      );
                    },
                    error: (e) => Center(
                      child: Text(
                        'Erro: ${e.failure.message}',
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

class _EmptyHistoryView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.history,
            size: 64,
            color:
                AppColors.textSecondary.withOpacity( 0.3),
          ),
          const SizedBox(height: 16),
          Text(
            'Nenhuma análise ainda',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Faça upload de um extrato para começar',
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ],
      ),
    );
  }
}

class _HistoryListView extends StatelessWidget {
  final List analyses;

  const _HistoryListView({required this.analyses});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(
      locale: 'pt_BR',
      symbol: 'R\$',
    );
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 768),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Histórico de Análises',
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 24),
              ...analyses.map((analysis) {
                return Padding(
                  padding:
                      const EdgeInsets.only(bottom: 12),
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => DashboardPage(
                            analysisId: analysis.id,
                          ),
                        ),
                      );
                    },
                    borderRadius:
                        BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.border,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding:
                                const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color:
                                  AppColors.primaryLight,
                              borderRadius:
                                  BorderRadius.circular(
                                      10),
                            ),
                            child: const Icon(
                              Icons.analytics_outlined,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [
                                Text(
                                  'Análise de ${DateFormat('dd/MM/yyyy').format(analysis.createdAt)}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        fontWeight:
                                            FontWeight
                                                .w600,
                                      ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Despesas: ${currencyFormat.format(analysis.totalExpense)}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: AppColors
                                            .textSecondary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right,
                            color: AppColors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
