// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$UploadEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String fileName, Uint8List fileBytes, String fileType)
        selectFile,
    required TResult Function() uploadFile,
    required TResult Function() clearFile,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String fileName, Uint8List fileBytes, String fileType)?
        selectFile,
    TResult? Function()? uploadFile,
    TResult? Function()? clearFile,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String fileName, Uint8List fileBytes, String fileType)?
        selectFile,
    TResult Function()? uploadFile,
    TResult Function()? clearFile,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SelectFile value) selectFile,
    required TResult Function(_UploadFile value) uploadFile,
    required TResult Function(_ClearFile value) clearFile,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SelectFile value)? selectFile,
    TResult? Function(_UploadFile value)? uploadFile,
    TResult? Function(_ClearFile value)? clearFile,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SelectFile value)? selectFile,
    TResult Function(_UploadFile value)? uploadFile,
    TResult Function(_ClearFile value)? clearFile,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UploadEventCopyWith<$Res> {
  factory $UploadEventCopyWith(
          UploadEvent value, $Res Function(UploadEvent) then) =
      _$UploadEventCopyWithImpl<$Res, UploadEvent>;
}

/// @nodoc
class _$UploadEventCopyWithImpl<$Res, $Val extends UploadEvent>
    implements $UploadEventCopyWith<$Res> {
  _$UploadEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$SelectFileImplCopyWith<$Res> {
  factory _$$SelectFileImplCopyWith(
          _$SelectFileImpl value, $Res Function(_$SelectFileImpl) then) =
      __$$SelectFileImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String fileName, Uint8List fileBytes, String fileType});
}

/// @nodoc
class __$$SelectFileImplCopyWithImpl<$Res>
    extends _$UploadEventCopyWithImpl<$Res, _$SelectFileImpl>
    implements _$$SelectFileImplCopyWith<$Res> {
  __$$SelectFileImplCopyWithImpl(
      _$SelectFileImpl _value, $Res Function(_$SelectFileImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileName = null,
    Object? fileBytes = null,
    Object? fileType = null,
  }) {
    return _then(_$SelectFileImpl(
      fileName: null == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String,
      fileBytes: null == fileBytes
          ? _value.fileBytes
          : fileBytes // ignore: cast_nullable_to_non_nullable
              as Uint8List,
      fileType: null == fileType
          ? _value.fileType
          : fileType // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SelectFileImpl implements _SelectFile {
  const _$SelectFileImpl(
      {required this.fileName,
      required this.fileBytes,
      required this.fileType});

  @override
  final String fileName;
  @override
  final Uint8List fileBytes;
  @override
  final String fileType;

  @override
  String toString() {
    return 'UploadEvent.selectFile(fileName: $fileName, fileBytes: $fileBytes, fileType: $fileType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectFileImpl &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            const DeepCollectionEquality().equals(other.fileBytes, fileBytes) &&
            (identical(other.fileType, fileType) ||
                other.fileType == fileType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, fileName,
      const DeepCollectionEquality().hash(fileBytes), fileType);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectFileImplCopyWith<_$SelectFileImpl> get copyWith =>
      __$$SelectFileImplCopyWithImpl<_$SelectFileImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String fileName, Uint8List fileBytes, String fileType)
        selectFile,
    required TResult Function() uploadFile,
    required TResult Function() clearFile,
  }) {
    return selectFile(fileName, fileBytes, fileType);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String fileName, Uint8List fileBytes, String fileType)?
        selectFile,
    TResult? Function()? uploadFile,
    TResult? Function()? clearFile,
  }) {
    return selectFile?.call(fileName, fileBytes, fileType);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String fileName, Uint8List fileBytes, String fileType)?
        selectFile,
    TResult Function()? uploadFile,
    TResult Function()? clearFile,
    required TResult orElse(),
  }) {
    if (selectFile != null) {
      return selectFile(fileName, fileBytes, fileType);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SelectFile value) selectFile,
    required TResult Function(_UploadFile value) uploadFile,
    required TResult Function(_ClearFile value) clearFile,
  }) {
    return selectFile(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SelectFile value)? selectFile,
    TResult? Function(_UploadFile value)? uploadFile,
    TResult? Function(_ClearFile value)? clearFile,
  }) {
    return selectFile?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SelectFile value)? selectFile,
    TResult Function(_UploadFile value)? uploadFile,
    TResult Function(_ClearFile value)? clearFile,
    required TResult orElse(),
  }) {
    if (selectFile != null) {
      return selectFile(this);
    }
    return orElse();
  }
}

abstract class _SelectFile implements UploadEvent {
  const factory _SelectFile(
      {required final String fileName,
      required final Uint8List fileBytes,
      required final String fileType}) = _$SelectFileImpl;

  String get fileName;
  Uint8List get fileBytes;
  String get fileType;
  @JsonKey(ignore: true)
  _$$SelectFileImplCopyWith<_$SelectFileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UploadFileImplCopyWith<$Res> {
  factory _$$UploadFileImplCopyWith(
          _$UploadFileImpl value, $Res Function(_$UploadFileImpl) then) =
      __$$UploadFileImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$UploadFileImplCopyWithImpl<$Res>
    extends _$UploadEventCopyWithImpl<$Res, _$UploadFileImpl>
    implements _$$UploadFileImplCopyWith<$Res> {
  __$$UploadFileImplCopyWithImpl(
      _$UploadFileImpl _value, $Res Function(_$UploadFileImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$UploadFileImpl implements _UploadFile {
  const _$UploadFileImpl();

  @override
  String toString() {
    return 'UploadEvent.uploadFile()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$UploadFileImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String fileName, Uint8List fileBytes, String fileType)
        selectFile,
    required TResult Function() uploadFile,
    required TResult Function() clearFile,
  }) {
    return uploadFile();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String fileName, Uint8List fileBytes, String fileType)?
        selectFile,
    TResult? Function()? uploadFile,
    TResult? Function()? clearFile,
  }) {
    return uploadFile?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String fileName, Uint8List fileBytes, String fileType)?
        selectFile,
    TResult Function()? uploadFile,
    TResult Function()? clearFile,
    required TResult orElse(),
  }) {
    if (uploadFile != null) {
      return uploadFile();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SelectFile value) selectFile,
    required TResult Function(_UploadFile value) uploadFile,
    required TResult Function(_ClearFile value) clearFile,
  }) {
    return uploadFile(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SelectFile value)? selectFile,
    TResult? Function(_UploadFile value)? uploadFile,
    TResult? Function(_ClearFile value)? clearFile,
  }) {
    return uploadFile?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SelectFile value)? selectFile,
    TResult Function(_UploadFile value)? uploadFile,
    TResult Function(_ClearFile value)? clearFile,
    required TResult orElse(),
  }) {
    if (uploadFile != null) {
      return uploadFile(this);
    }
    return orElse();
  }
}

abstract class _UploadFile implements UploadEvent {
  const factory _UploadFile() = _$UploadFileImpl;
}

/// @nodoc
abstract class _$$ClearFileImplCopyWith<$Res> {
  factory _$$ClearFileImplCopyWith(
          _$ClearFileImpl value, $Res Function(_$ClearFileImpl) then) =
      __$$ClearFileImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ClearFileImplCopyWithImpl<$Res>
    extends _$UploadEventCopyWithImpl<$Res, _$ClearFileImpl>
    implements _$$ClearFileImplCopyWith<$Res> {
  __$$ClearFileImplCopyWithImpl(
      _$ClearFileImpl _value, $Res Function(_$ClearFileImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ClearFileImpl implements _ClearFile {
  const _$ClearFileImpl();

  @override
  String toString() {
    return 'UploadEvent.clearFile()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ClearFileImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String fileName, Uint8List fileBytes, String fileType)
        selectFile,
    required TResult Function() uploadFile,
    required TResult Function() clearFile,
  }) {
    return clearFile();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String fileName, Uint8List fileBytes, String fileType)?
        selectFile,
    TResult? Function()? uploadFile,
    TResult? Function()? clearFile,
  }) {
    return clearFile?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String fileName, Uint8List fileBytes, String fileType)?
        selectFile,
    TResult Function()? uploadFile,
    TResult Function()? clearFile,
    required TResult orElse(),
  }) {
    if (clearFile != null) {
      return clearFile();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SelectFile value) selectFile,
    required TResult Function(_UploadFile value) uploadFile,
    required TResult Function(_ClearFile value) clearFile,
  }) {
    return clearFile(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SelectFile value)? selectFile,
    TResult? Function(_UploadFile value)? uploadFile,
    TResult? Function(_ClearFile value)? clearFile,
  }) {
    return clearFile?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SelectFile value)? selectFile,
    TResult Function(_UploadFile value)? uploadFile,
    TResult Function(_ClearFile value)? clearFile,
    required TResult orElse(),
  }) {
    if (clearFile != null) {
      return clearFile(this);
    }
    return orElse();
  }
}

abstract class _ClearFile implements UploadEvent {
  const factory _ClearFile() = _$ClearFileImpl;
}
