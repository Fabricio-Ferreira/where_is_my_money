// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$UploadState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(
            String fileName, Uint8List fileBytes, String fileType)
        fileSelected,
    required TResult Function(String fileName) uploading,
    required TResult Function(UploadEntity upload) uploaded,
    required TResult Function(Failure failure) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String fileName, Uint8List fileBytes, String fileType)?
        fileSelected,
    TResult? Function(String fileName)? uploading,
    TResult? Function(UploadEntity upload)? uploaded,
    TResult? Function(Failure failure)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String fileName, Uint8List fileBytes, String fileType)?
        fileSelected,
    TResult Function(String fileName)? uploading,
    TResult Function(UploadEntity upload)? uploaded,
    TResult Function(Failure failure)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_FileSelected value) fileSelected,
    required TResult Function(_Uploading value) uploading,
    required TResult Function(_Uploaded value) uploaded,
    required TResult Function(_Error value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_FileSelected value)? fileSelected,
    TResult? Function(_Uploading value)? uploading,
    TResult? Function(_Uploaded value)? uploaded,
    TResult? Function(_Error value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_FileSelected value)? fileSelected,
    TResult Function(_Uploading value)? uploading,
    TResult Function(_Uploaded value)? uploaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UploadStateCopyWith<$Res> {
  factory $UploadStateCopyWith(
          UploadState value, $Res Function(UploadState) then) =
      _$UploadStateCopyWithImpl<$Res, UploadState>;
}

/// @nodoc
class _$UploadStateCopyWithImpl<$Res, $Val extends UploadState>
    implements $UploadStateCopyWith<$Res> {
  _$UploadStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$UploadStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'UploadState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(
            String fileName, Uint8List fileBytes, String fileType)
        fileSelected,
    required TResult Function(String fileName) uploading,
    required TResult Function(UploadEntity upload) uploaded,
    required TResult Function(Failure failure) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String fileName, Uint8List fileBytes, String fileType)?
        fileSelected,
    TResult? Function(String fileName)? uploading,
    TResult? Function(UploadEntity upload)? uploaded,
    TResult? Function(Failure failure)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String fileName, Uint8List fileBytes, String fileType)?
        fileSelected,
    TResult Function(String fileName)? uploading,
    TResult Function(UploadEntity upload)? uploaded,
    TResult Function(Failure failure)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_FileSelected value) fileSelected,
    required TResult Function(_Uploading value) uploading,
    required TResult Function(_Uploaded value) uploaded,
    required TResult Function(_Error value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_FileSelected value)? fileSelected,
    TResult? Function(_Uploading value)? uploading,
    TResult? Function(_Uploaded value)? uploaded,
    TResult? Function(_Error value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_FileSelected value)? fileSelected,
    TResult Function(_Uploading value)? uploading,
    TResult Function(_Uploaded value)? uploaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements UploadState {
  const factory _Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$FileSelectedImplCopyWith<$Res> {
  factory _$$FileSelectedImplCopyWith(
          _$FileSelectedImpl value, $Res Function(_$FileSelectedImpl) then) =
      __$$FileSelectedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String fileName, Uint8List fileBytes, String fileType});
}

/// @nodoc
class __$$FileSelectedImplCopyWithImpl<$Res>
    extends _$UploadStateCopyWithImpl<$Res, _$FileSelectedImpl>
    implements _$$FileSelectedImplCopyWith<$Res> {
  __$$FileSelectedImplCopyWithImpl(
      _$FileSelectedImpl _value, $Res Function(_$FileSelectedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileName = null,
    Object? fileBytes = null,
    Object? fileType = null,
  }) {
    return _then(_$FileSelectedImpl(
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

class _$FileSelectedImpl implements _FileSelected {
  const _$FileSelectedImpl(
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
    return 'UploadState.fileSelected(fileName: $fileName, fileBytes: $fileBytes, fileType: $fileType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FileSelectedImpl &&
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
  _$$FileSelectedImplCopyWith<_$FileSelectedImpl> get copyWith =>
      __$$FileSelectedImplCopyWithImpl<_$FileSelectedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(
            String fileName, Uint8List fileBytes, String fileType)
        fileSelected,
    required TResult Function(String fileName) uploading,
    required TResult Function(UploadEntity upload) uploaded,
    required TResult Function(Failure failure) error,
  }) {
    return fileSelected(fileName, fileBytes, fileType);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String fileName, Uint8List fileBytes, String fileType)?
        fileSelected,
    TResult? Function(String fileName)? uploading,
    TResult? Function(UploadEntity upload)? uploaded,
    TResult? Function(Failure failure)? error,
  }) {
    return fileSelected?.call(fileName, fileBytes, fileType);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String fileName, Uint8List fileBytes, String fileType)?
        fileSelected,
    TResult Function(String fileName)? uploading,
    TResult Function(UploadEntity upload)? uploaded,
    TResult Function(Failure failure)? error,
    required TResult orElse(),
  }) {
    if (fileSelected != null) {
      return fileSelected(fileName, fileBytes, fileType);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_FileSelected value) fileSelected,
    required TResult Function(_Uploading value) uploading,
    required TResult Function(_Uploaded value) uploaded,
    required TResult Function(_Error value) error,
  }) {
    return fileSelected(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_FileSelected value)? fileSelected,
    TResult? Function(_Uploading value)? uploading,
    TResult? Function(_Uploaded value)? uploaded,
    TResult? Function(_Error value)? error,
  }) {
    return fileSelected?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_FileSelected value)? fileSelected,
    TResult Function(_Uploading value)? uploading,
    TResult Function(_Uploaded value)? uploaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (fileSelected != null) {
      return fileSelected(this);
    }
    return orElse();
  }
}

abstract class _FileSelected implements UploadState {
  const factory _FileSelected(
      {required final String fileName,
      required final Uint8List fileBytes,
      required final String fileType}) = _$FileSelectedImpl;

  String get fileName;
  Uint8List get fileBytes;
  String get fileType;
  @JsonKey(ignore: true)
  _$$FileSelectedImplCopyWith<_$FileSelectedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UploadingImplCopyWith<$Res> {
  factory _$$UploadingImplCopyWith(
          _$UploadingImpl value, $Res Function(_$UploadingImpl) then) =
      __$$UploadingImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String fileName});
}

/// @nodoc
class __$$UploadingImplCopyWithImpl<$Res>
    extends _$UploadStateCopyWithImpl<$Res, _$UploadingImpl>
    implements _$$UploadingImplCopyWith<$Res> {
  __$$UploadingImplCopyWithImpl(
      _$UploadingImpl _value, $Res Function(_$UploadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileName = null,
  }) {
    return _then(_$UploadingImpl(
      fileName: null == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$UploadingImpl implements _Uploading {
  const _$UploadingImpl({required this.fileName});

  @override
  final String fileName;

  @override
  String toString() {
    return 'UploadState.uploading(fileName: $fileName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UploadingImpl &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName));
  }

  @override
  int get hashCode => Object.hash(runtimeType, fileName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UploadingImplCopyWith<_$UploadingImpl> get copyWith =>
      __$$UploadingImplCopyWithImpl<_$UploadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(
            String fileName, Uint8List fileBytes, String fileType)
        fileSelected,
    required TResult Function(String fileName) uploading,
    required TResult Function(UploadEntity upload) uploaded,
    required TResult Function(Failure failure) error,
  }) {
    return uploading(fileName);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String fileName, Uint8List fileBytes, String fileType)?
        fileSelected,
    TResult? Function(String fileName)? uploading,
    TResult? Function(UploadEntity upload)? uploaded,
    TResult? Function(Failure failure)? error,
  }) {
    return uploading?.call(fileName);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String fileName, Uint8List fileBytes, String fileType)?
        fileSelected,
    TResult Function(String fileName)? uploading,
    TResult Function(UploadEntity upload)? uploaded,
    TResult Function(Failure failure)? error,
    required TResult orElse(),
  }) {
    if (uploading != null) {
      return uploading(fileName);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_FileSelected value) fileSelected,
    required TResult Function(_Uploading value) uploading,
    required TResult Function(_Uploaded value) uploaded,
    required TResult Function(_Error value) error,
  }) {
    return uploading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_FileSelected value)? fileSelected,
    TResult? Function(_Uploading value)? uploading,
    TResult? Function(_Uploaded value)? uploaded,
    TResult? Function(_Error value)? error,
  }) {
    return uploading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_FileSelected value)? fileSelected,
    TResult Function(_Uploading value)? uploading,
    TResult Function(_Uploaded value)? uploaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (uploading != null) {
      return uploading(this);
    }
    return orElse();
  }
}

abstract class _Uploading implements UploadState {
  const factory _Uploading({required final String fileName}) = _$UploadingImpl;

  String get fileName;
  @JsonKey(ignore: true)
  _$$UploadingImplCopyWith<_$UploadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UploadedImplCopyWith<$Res> {
  factory _$$UploadedImplCopyWith(
          _$UploadedImpl value, $Res Function(_$UploadedImpl) then) =
      __$$UploadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({UploadEntity upload});
}

/// @nodoc
class __$$UploadedImplCopyWithImpl<$Res>
    extends _$UploadStateCopyWithImpl<$Res, _$UploadedImpl>
    implements _$$UploadedImplCopyWith<$Res> {
  __$$UploadedImplCopyWithImpl(
      _$UploadedImpl _value, $Res Function(_$UploadedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? upload = null,
  }) {
    return _then(_$UploadedImpl(
      null == upload
          ? _value.upload
          : upload // ignore: cast_nullable_to_non_nullable
              as UploadEntity,
    ));
  }
}

/// @nodoc

class _$UploadedImpl implements _Uploaded {
  const _$UploadedImpl(this.upload);

  @override
  final UploadEntity upload;

  @override
  String toString() {
    return 'UploadState.uploaded(upload: $upload)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UploadedImpl &&
            (identical(other.upload, upload) || other.upload == upload));
  }

  @override
  int get hashCode => Object.hash(runtimeType, upload);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UploadedImplCopyWith<_$UploadedImpl> get copyWith =>
      __$$UploadedImplCopyWithImpl<_$UploadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(
            String fileName, Uint8List fileBytes, String fileType)
        fileSelected,
    required TResult Function(String fileName) uploading,
    required TResult Function(UploadEntity upload) uploaded,
    required TResult Function(Failure failure) error,
  }) {
    return uploaded(upload);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String fileName, Uint8List fileBytes, String fileType)?
        fileSelected,
    TResult? Function(String fileName)? uploading,
    TResult? Function(UploadEntity upload)? uploaded,
    TResult? Function(Failure failure)? error,
  }) {
    return uploaded?.call(upload);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String fileName, Uint8List fileBytes, String fileType)?
        fileSelected,
    TResult Function(String fileName)? uploading,
    TResult Function(UploadEntity upload)? uploaded,
    TResult Function(Failure failure)? error,
    required TResult orElse(),
  }) {
    if (uploaded != null) {
      return uploaded(upload);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_FileSelected value) fileSelected,
    required TResult Function(_Uploading value) uploading,
    required TResult Function(_Uploaded value) uploaded,
    required TResult Function(_Error value) error,
  }) {
    return uploaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_FileSelected value)? fileSelected,
    TResult? Function(_Uploading value)? uploading,
    TResult? Function(_Uploaded value)? uploaded,
    TResult? Function(_Error value)? error,
  }) {
    return uploaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_FileSelected value)? fileSelected,
    TResult Function(_Uploading value)? uploading,
    TResult Function(_Uploaded value)? uploaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (uploaded != null) {
      return uploaded(this);
    }
    return orElse();
  }
}

abstract class _Uploaded implements UploadState {
  const factory _Uploaded(final UploadEntity upload) = _$UploadedImpl;

  UploadEntity get upload;
  @JsonKey(ignore: true)
  _$$UploadedImplCopyWith<_$UploadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
          _$ErrorImpl value, $Res Function(_$ErrorImpl) then) =
      __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Failure failure});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$UploadStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
      _$ErrorImpl _value, $Res Function(_$ErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? failure = null,
  }) {
    return _then(_$ErrorImpl(
      null == failure
          ? _value.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure,
    ));
  }
}

/// @nodoc

class _$ErrorImpl implements _Error {
  const _$ErrorImpl(this.failure);

  @override
  final Failure failure;

  @override
  String toString() {
    return 'UploadState.error(failure: $failure)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(
            String fileName, Uint8List fileBytes, String fileType)
        fileSelected,
    required TResult Function(String fileName) uploading,
    required TResult Function(UploadEntity upload) uploaded,
    required TResult Function(Failure failure) error,
  }) {
    return error(failure);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String fileName, Uint8List fileBytes, String fileType)?
        fileSelected,
    TResult? Function(String fileName)? uploading,
    TResult? Function(UploadEntity upload)? uploaded,
    TResult? Function(Failure failure)? error,
  }) {
    return error?.call(failure);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String fileName, Uint8List fileBytes, String fileType)?
        fileSelected,
    TResult Function(String fileName)? uploading,
    TResult Function(UploadEntity upload)? uploaded,
    TResult Function(Failure failure)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(failure);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_FileSelected value) fileSelected,
    required TResult Function(_Uploading value) uploading,
    required TResult Function(_Uploaded value) uploaded,
    required TResult Function(_Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_FileSelected value)? fileSelected,
    TResult? Function(_Uploading value)? uploading,
    TResult? Function(_Uploaded value)? uploaded,
    TResult? Function(_Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_FileSelected value)? fileSelected,
    TResult Function(_Uploading value)? uploading,
    TResult Function(_Uploaded value)? uploaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements UploadState {
  const factory _Error(final Failure failure) = _$ErrorImpl;

  Failure get failure;
  @JsonKey(ignore: true)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
