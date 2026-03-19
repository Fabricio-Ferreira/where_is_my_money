import 'package:freezed_annotation/freezed_annotation.dart';
part 'analysis_event.freezed.dart';

@freezed
class AnalysisEvent with _$AnalysisEvent {
  const factory AnalysisEvent.runAnalysis(
    String uploadId,
  ) = _RunAnalysis;
  const factory AnalysisEvent.loadAnalysis(
    String analysisId,
  ) = _LoadAnalysis;
  const factory AnalysisEvent.loadHistory() = _LoadHistory;
}
