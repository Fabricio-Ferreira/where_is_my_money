import 'package:finance_ai/core/error/exceptions.dart';
import 'package:finance_ai/features/analysis/data/models/analysis_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AnalysisRemoteDataSource {
  Future<AnalysisModel> runAnalysis(String uploadId);
  Future<AnalysisModel> getAnalysis(String analysisId);
  Future<AnalysisModel> getAnalysisByUploadId(
    String uploadId,
  );
  Future<List<AnalysisModel>> getUserAnalyses();
}

class AnalysisRemoteDataSourceImpl
    implements AnalysisRemoteDataSource {
  final SupabaseClient client;
  const AnalysisRemoteDataSourceImpl({
    required this.client,
  });

  @override
  Future<AnalysisModel> runAnalysis(String uploadId) async {
    try {
      final response = await client.functions.invoke(
        'analyze-extract',
        body: {'upload_id': uploadId},
      );
      if (response.status != 200) {
        throw const ServerException('Analysis failed');
      }
      final data =
          response.data as Map<String, dynamic>;
      final analysisId = data['analysis_id'] as String;
      return getAnalysis(analysisId);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<AnalysisModel> getAnalysis(
    String analysisId,
  ) async {
    try {
      final data = await client
          .from('analyses')
          .select()
          .eq('id', analysisId)
          .single();
      return AnalysisModel.fromJson(data);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<AnalysisModel> getAnalysisByUploadId(
    String uploadId,
  ) async {
    try {
      final data = await client
          .from('analyses')
          .select()
          .eq('upload_id', uploadId)
          .single();
      return AnalysisModel.fromJson(data);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<AnalysisModel>> getUserAnalyses() async {
    try {
      final userId = client.auth.currentUser!.id;
      final data = await client
          .from('analyses')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false);
      return (data as List)
          .map((e) => AnalysisModel.fromJson(
              e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
