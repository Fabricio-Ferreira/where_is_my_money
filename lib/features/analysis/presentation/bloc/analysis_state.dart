import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:finance_ai/core/error/failures.dart';
import 'package:finance_ai/features/analysis/domain/entities/analysis_entity.dart';
part 'analysis_state.freezed.dart';

@freezed
class AnalysisState with _$AnalysisState {
  const factory AnalysisState.initial() = _Initial;
  const factory AnalysisState.loading() = _Loading;
  const factory AnalysisState.analyzing() = _Analyzing;
  const factory AnalysisState.loaded(
    AnalysisEntity analysis,
  ) = _Loaded;
  const factory AnalysisState.historyLoaded(
    List<AnalysisEntity> analyses,
  ) = _HistoryLoaded;
  const factory AnalysisState.error(Failure failure) =
      _Error;
}
