import 'package:equatable/equatable.dart';

enum UploadStatus { pending, processing, completed, failed }

class UploadEntity extends Equatable {
  final String id;
  final String userId;
  final String fileName;
  final String filePath;
  final String fileType;
  final UploadStatus status;
  final DateTime createdAt;

  const UploadEntity({
    required this.id,
    required this.userId,
    required this.fileName,
    required this.filePath,
    required this.fileType,
    required this.status,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        fileName,
        filePath,
        fileType,
        status,
        createdAt,
      ];
}
