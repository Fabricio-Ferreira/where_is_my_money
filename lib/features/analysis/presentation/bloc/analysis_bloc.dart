import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:finance_ai/core/usecases/usecase.dart';
import 'package:finance_ai/features/analysis/domain/usecases/get_analysis.dart';
import 'package:finance_ai/features/analysis/domain/usecases/get_user_analyses.dart';
import 'package:finance_ai/features/analysis/domain/usecases/run_analysis.dart';
import 'package:finance_ai/features/analysis/presentation/bloc/analysis_event.dart';
import 'package:finance_ai/features/analysis/presentation/bloc/analysis_state.dart';

class AnalysisBloc
    extends Bloc<AnalysisEvent, AnalysisState> {
  final RunAnalysis _runAnalysis;
  final GetAnalysis _getAnalysis;
  final GetUserAnalyses _getUserAnalyses;

  AnalysisBloc({
    required RunAnalysis runAnalysis,
    required GetAnalysis getAnalysis,
    required GetUserAnalyses getUserAnalyses,
  })  : _runAnalysis = runAnalysis,
        _getAnalysis = getAnalysis,
        _getUserAnalyses = getUserAnalyses,
        super(const AnalysisState.initial()) {
    on<AnalysisEvent>((event, emit) async {
      await event.map(
        runAnalysis: (e) => _onRunAnalysis(e.uploadId, emit),
        loadAnalysis: (e) => _onLoadAnalysis(e.analysisId, emit),
        loadHistory: (_) => _onLoadHistory(emit),
      );
    });
  }

  Future<void> _onRunAnalysis(
    String uploadId,
    Emitter<AnalysisState> emit,
  ) async {
    emit(const AnalysisState.analyzing());
    final result = await _runAnalysis(uploadId);
    result.fold(
      (failure) => emit(AnalysisState.error(failure)),
      (analysis) => emit(AnalysisState.loaded(analysis)),
    );
  }

  Future<void> _onLoadAnalysis(
    String analysisId,
    Emitter<AnalysisState> emit,
  ) async {
    emit(const AnalysisState.loading());
    final result = await _getAnalysis(analysisId);
    result.fold(
      (failure) => emit(AnalysisState.error(failure)),
      (analysis) => emit(AnalysisState.loaded(analysis)),
    );
  }

  Future<void> _onLoadHistory(Emitter<AnalysisState> emit) async {
    emit(const AnalysisState.loading());
    final result =
        await _getUserAnalyses(const NoParams());
    result.fold(
      (failure) => emit(AnalysisState.error(failure)),
      (analyses) =>
          emit(AnalysisState.historyLoaded(analyses)),
    );
  }
}
