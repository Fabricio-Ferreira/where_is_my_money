import 'package:finance_ai/features/upload/domain/entities/upload_entity.dart';

class UploadModel extends UploadEntity {
  const UploadModel({
    required super.id,
    required super.userId,
    required super.fileName,
    required super.filePath,
    required super.fileType,
    required super.status,
    required super.createdAt,
  });

  factory UploadModel.fromJson(Map<String, dynamic> json) {
    return UploadModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      fileName: json['file_name'] as String,
      filePath: json['file_path'] as String,
      fileType: json['file_type'] as String,
      status: _parseStatus(json['status'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'file_name': fileName,
      'file_path': filePath,
      'file_type': fileType,
      'status': status.name,
      'created_at': createdAt.toIso8601String(),
    };
  }

  static UploadStatus _parseStatus(String status) {
    return UploadStatus.values.firstWhere(
      (e) => e.name == status,
      orElse: () => UploadStatus.pending,
    );
  }
}
