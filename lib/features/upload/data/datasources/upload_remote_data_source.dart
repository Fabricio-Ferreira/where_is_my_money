import 'dart:typed_data';

import 'package:finance_ai/core/constants/app_constants.dart';
import 'package:finance_ai/core/error/exceptions.dart' as core;
import 'package:finance_ai/features/upload/data/models/upload_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class UploadRemoteDataSource {
  Future<UploadModel> uploadFile({
    required String fileName,
    required Uint8List fileBytes,
    required String fileType,
  });

  Future<UploadModel> getUploadStatus(String uploadId);

  Future<List<UploadModel>> getUserUploads();
}

class UploadRemoteDataSourceImpl
    implements UploadRemoteDataSource {
  final SupabaseClient client;

  const UploadRemoteDataSourceImpl({required this.client});

  @override
  Future<UploadModel> uploadFile({
    required String fileName,
    required Uint8List fileBytes,
    required String fileType,
  }) async {
    try {
      var user = client.auth.currentUser;
      if (user == null) {
        await client.auth.signInAnonymously();
        user = client.auth.currentUser;
        if (user == null) {
          throw core.StorageException('Failed to create session');
        }
      }
      final userId = user.id;
      final filePath =
          '$userId/${DateTime.now().millisecondsSinceEpoch}_$fileName';

      await client.storage
          .from(AppConstants.storageBucket)
          .uploadBinary(filePath, fileBytes);

      final data = await client
          .from('uploads')
          .insert({
            'user_id': userId,
            'file_name': fileName,
            'file_path': filePath,
            'file_type': fileType,
            'status': 'pending',
            'created_at': DateTime.now().toIso8601String(),
          })
          .select()
          .single();

      return UploadModel.fromJson(data);
    } catch (e) {
      throw core.StorageException(e.toString());
    }
  }

  @override
  Future<UploadModel> getUploadStatus(String uploadId) async {
    try {
      final data = await client
          .from('uploads')
          .select()
          .eq('id', uploadId)
          .single();

      return UploadModel.fromJson(data);
    } catch (e) {
      throw core.ServerException(e.toString());
    }
  }

  @override
  Future<List<UploadModel>> getUserUploads() async {
    try {
      final user = client.auth.currentUser;
      if (user == null) return [];
      final userId = user.id;
      final data = await client
          .from('uploads')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      return (data as List)
          .map((e) => UploadModel.fromJson(e))
          .toList();
    } catch (e) {
      throw core.ServerException(e.toString());
    }
  }
}
