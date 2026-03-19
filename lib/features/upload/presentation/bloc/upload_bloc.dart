import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:finance_ai/features/upload/domain/usecases/upload_file.dart';
import 'package:finance_ai/features/upload/presentation/bloc/upload_event.dart';
import 'package:finance_ai/features/upload/presentation/bloc/upload_state.dart';

class UploadBloc extends Bloc<UploadEvent, UploadState> {
  final UploadFile _uploadFile;
  String? _selectedFileName;
  Uint8List? _selectedFileBytes;
  String? _selectedFileType;

  UploadBloc({required UploadFile uploadFile})
      : _uploadFile = uploadFile,
        super(const UploadState.initial()) {
    on<UploadEvent>((event, emit) async {
      await event.map(
        selectFile: (e) =>
            _onSelectFile(e.fileName, e.fileBytes, e.fileType, emit),
        uploadFile: (_) => _onUploadFile(emit),
        clearFile: (_) => _onClearFile(emit),
      );
    });
  }

  Future<void> _onSelectFile(
    String fileName,
    Uint8List fileBytes,
    String fileType,
    Emitter<UploadState> emit,
  ) async {
    _selectedFileName = fileName;
    _selectedFileBytes = fileBytes;
    _selectedFileType = fileType;
    emit(UploadState.fileSelected(
      fileName: fileName,
      fileBytes: fileBytes,
      fileType: fileType,
    ));
  }

  Future<void> _onUploadFile(Emitter<UploadState> emit) async {
    if (_selectedFileName == null ||
        _selectedFileBytes == null ||
        _selectedFileType == null) {
      return;
    }
    emit(UploadState.uploading(fileName: _selectedFileName!));
    final result = await _uploadFile(UploadFileParams(
      fileName: _selectedFileName!,
      fileBytes: _selectedFileBytes!,
      fileType: _selectedFileType!,
    ));
    result.fold(
      (failure) => emit(UploadState.error(failure)),
      (upload) => emit(UploadState.uploaded(upload)),
    );
  }

  Future<void> _onClearFile(Emitter<UploadState> emit) async {
    _selectedFileName = null;
    _selectedFileBytes = null;
    _selectedFileType = null;
    emit(const UploadState.initial());
  }
}
