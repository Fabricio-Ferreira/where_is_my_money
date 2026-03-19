import 'dart:convert';
import 'package:finance_ai/features/analysis/domain/entities/analysis_entity.dart';

class AnalysisModel extends AnalysisEntity {
  const AnalysisModel({
    required super.id,
    required super.uploadId,
    required super.userId,
    required super.summary,
    required super.insights,
    required super.totalIncome,
    required super.totalExpense,
    required super.createdAt,
  });

  factory AnalysisModel.fromJson(Map<String, dynamic> json) {
    return AnalysisModel(
      id: json['id'] as String,
      uploadId: json['upload_id'] as String,
      userId: json['user_id'] as String,
      summary: json['summary'] is String
          ? jsonDecode(json['summary'] as String)
              as Map<String, dynamic>
          : json['summary'] as Map<String, dynamic>? ?? {},
      insights: json['insights'] is String
          ? (jsonDecode(json['insights'] as String) as List)
              .cast<Map<String, dynamic>>()
          : (json['insights'] as List?)
                  ?.cast<Map<String, dynamic>>() ??
              [],
      totalIncome:
          (json['total_income'] as num?)?.toDouble() ?? 0,
      totalExpense:
          (json['total_expense'] as num?)?.toDouble() ?? 0,
      createdAt:
          DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'upload_id': uploadId,
      'user_id': userId,
      'summary': summary,
      'insights': insights,
      'total_income': totalIncome,
      'total_expense': totalExpense,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
