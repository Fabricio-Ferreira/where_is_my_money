// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analysis_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AnalysisEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String uploadId) runAnalysis,
    required TResult Function(String analysisId) loadAnalysis,
    required TResult Function() loadHistory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String uploadId)? runAnalysis,
    TResult? Function(String analysisId)? loadAnalysis,
    TResult? Function()? loadHistory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String uploadId)? runAnalysis,
    TResult Function(String analysisId)? loadAnalysis,
    TResult Function()? loadHistory,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_RunAnalysis value) runAnalysis,
    required TResult Function(_LoadAnalysis value) loadAnalysis,
    required TResult Function(_LoadHistory value) loadHistory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_RunAnalysis value)? runAnalysis,
    TResult? Function(_LoadAnalysis value)? loadAnalysis,
    TResult? Function(_LoadHistory value)? loadHistory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_RunAnalysis value)? runAnalysis,
    TResult Function(_LoadAnalysis value)? loadAnalysis,
    TResult Function(_LoadHistory value)? loadHistory,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalysisEventCopyWith<$Res> {
  factory $AnalysisEventCopyWith(
          AnalysisEvent value, $Res Function(AnalysisEvent) then) =
      _$AnalysisEventCopyWithImpl<$Res, AnalysisEvent>;
}

/// @nodoc
class _$AnalysisEventCopyWithImpl<$Res, $Val extends AnalysisEvent>
    implements $AnalysisEventCopyWith<$Res> {
  _$AnalysisEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$RunAnalysisImplCopyWith<$Res> {
  factory _$$RunAnalysisImplCopyWith(
          _$RunAnalysisImpl value, $Res Function(_$RunAnalysisImpl) then) =
      __$$RunAnalysisImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String uploadId});
}

/// @nodoc
class __$$RunAnalysisImplCopyWithImpl<$Res>
    extends _$AnalysisEventCopyWithImpl<$Res, _$RunAnalysisImpl>
    implements _$$RunAnalysisImplCopyWith<$Res> {
  __$$RunAnalysisImplCopyWithImpl(
      _$RunAnalysisImpl _value, $Res Function(_$RunAnalysisImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uploadId = null,
  }) {
    return _then(_$RunAnalysisImpl(
      null == uploadId
          ? _value.uploadId
          : uploadId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$RunAnalysisImpl implements _RunAnalysis {
  const _$RunAnalysisImpl(this.uploadId);

  @override
  final String uploadId;

  @override
  String toString() {
    return 'AnalysisEvent.runAnalysis(uploadId: $uploadId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RunAnalysisImpl &&
            (identical(other.uploadId, uploadId) ||
                other.uploadId == uploadId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, uploadId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RunAnalysisImplCopyWith<_$RunAnalysisImpl> get copyWith =>
      __$$RunAnalysisImplCopyWithImpl<_$RunAnalysisImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String uploadId) runAnalysis,
    required TResult Function(String analysisId) loadAnalysis,
    required TResult Function() loadHistory,
  }) {
    return runAnalysis(uploadId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String uploadId)? runAnalysis,
    TResult? Function(String analysisId)? loadAnalysis,
    TResult? Function()? loadHistory,
  }) {
    return runAnalysis?.call(uploadId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String uploadId)? runAnalysis,
    TResult Function(String analysisId)? loadAnalysis,
    TResult Function()? loadHistory,
    required TResult orElse(),
  }) {
    if (runAnalysis != null) {
      return runAnalysis(uploadId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_RunAnalysis value) runAnalysis,
    required TResult Function(_LoadAnalysis value) loadAnalysis,
    required TResult Function(_LoadHistory value) loadHistory,
  }) {
    return runAnalysis(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_RunAnalysis value)? runAnalysis,
    TResult? Function(_LoadAnalysis value)? loadAnalysis,
    TResult? Function(_LoadHistory value)? loadHistory,
  }) {
    return runAnalysis?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_RunAnalysis value)? runAnalysis,
    TResult Function(_LoadAnalysis value)? loadAnalysis,
    TResult Function(_LoadHistory value)? loadHistory,
    required TResult orElse(),
  }) {
    if (runAnalysis != null) {
      return runAnalysis(this);
    }
    return orElse();
  }
}

abstract class _RunAnalysis implements AnalysisEvent {
  const factory _RunAnalysis(final String uploadId) = _$RunAnalysisImpl;

  String get uploadId;
  @JsonKey(ignore: true)
  _$$RunAnalysisImplCopyWith<_$RunAnalysisImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoadAnalysisImplCopyWith<$Res> {
  factory _$$LoadAnalysisImplCopyWith(
          _$LoadAnalysisImpl value, $Res Function(_$LoadAnalysisImpl) then) =
      __$$LoadAnalysisImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String analysisId});
}

/// @nodoc
class __$$LoadAnalysisImplCopyWithImpl<$Res>
    extends _$AnalysisEventCopyWithImpl<$Res, _$LoadAnalysisImpl>
    implements _$$LoadAnalysisImplCopyWith<$Res> {
  __$$LoadAnalysisImplCopyWithImpl(
      _$LoadAnalysisImpl _value, $Res Function(_$LoadAnalysisImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? analysisId = null,
  }) {
    return _then(_$LoadAnalysisImpl(
      null == analysisId
          ? _value.analysisId
          : analysisId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$LoadAnalysisImpl implements _LoadAnalysis {
  const _$LoadAnalysisImpl(this.analysisId);

  @override
  final String analysisId;

  @override
  String toString() {
    return 'AnalysisEvent.loadAnalysis(analysisId: $analysisId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadAnalysisImpl &&
            (identical(other.analysisId, analysisId) ||
                other.analysisId == analysisId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, analysisId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadAnalysisImplCopyWith<_$LoadAnalysisImpl> get copyWith =>
      __$$LoadAnalysisImplCopyWithImpl<_$LoadAnalysisImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String uploadId) runAnalysis,
    required TResult Function(String analysisId) loadAnalysis,
    required TResult Function() loadHistory,
  }) {
    return loadAnalysis(analysisId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String uploadId)? runAnalysis,
    TResult? Function(String analysisId)? loadAnalysis,
    TResult? Function()? loadHistory,
  }) {
    return loadAnalysis?.call(analysisId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String uploadId)? runAnalysis,
    TResult Function(String analysisId)? loadAnalysis,
    TResult Function()? loadHistory,
    required TResult orElse(),
  }) {
    if (loadAnalysis != null) {
      return loadAnalysis(analysisId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_RunAnalysis value) runAnalysis,
    required TResult Function(_LoadAnalysis value) loadAnalysis,
    required TResult Function(_LoadHistory value) loadHistory,
  }) {
    return loadAnalysis(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_RunAnalysis value)? runAnalysis,
    TResult? Function(_LoadAnalysis value)? loadAnalysis,
    TResult? Function(_LoadHistory value)? loadHistory,
  }) {
    return loadAnalysis?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_RunAnalysis value)? runAnalysis,
    TResult Function(_LoadAnalysis value)? loadAnalysis,
    TResult Function(_LoadHistory value)? loadHistory,
    required TResult orElse(),
  }) {
    if (loadAnalysis != null) {
      return loadAnalysis(this);
    }
    return orElse();
  }
}

abstract class _LoadAnalysis implements AnalysisEvent {
  const factory _LoadAnalysis(final String analysisId) = _$LoadAnalysisImpl;

  String get analysisId;
  @JsonKey(ignore: true)
  _$$LoadAnalysisImplCopyWith<_$LoadAnalysisImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoadHistoryImplCopyWith<$Res> {
  factory _$$LoadHistoryImplCopyWith(
          _$LoadHistoryImpl value, $Res Function(_$LoadHistoryImpl) then) =
      __$$LoadHistoryImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadHistoryImplCopyWithImpl<$Res>
    extends _$AnalysisEventCopyWithImpl<$Res, _$LoadHistoryImpl>
    implements _$$LoadHistoryImplCopyWith<$Res> {
  __$$LoadHistoryImplCopyWithImpl(
      _$LoadHistoryImpl _value, $Res Function(_$LoadHistoryImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LoadHistoryImpl implements _LoadHistory {
  const _$LoadHistoryImpl();

  @override
  String toString() {
    return 'AnalysisEvent.loadHistory()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadHistoryImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String uploadId) runAnalysis,
    required TResult Function(String analysisId) loadAnalysis,
    required TResult Function() loadHistory,
  }) {
    return loadHistory();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String uploadId)? runAnalysis,
    TResult? Function(String analysisId)? loadAnalysis,
    TResult? Function()? loadHistory,
  }) {
    return loadHistory?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String uploadId)? runAnalysis,
    TResult Function(String analysisId)? loadAnalysis,
    TResult Function()? loadHistory,
    required TResult orElse(),
  }) {
    if (loadHistory != null) {
      return loadHistory();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_RunAnalysis value) runAnalysis,
    required TResult Function(_LoadAnalysis value) loadAnalysis,
    required TResult Function(_LoadHistory value) loadHistory,
  }) {
    return loadHistory(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_RunAnalysis value)? runAnalysis,
    TResult? Function(_LoadAnalysis value)? loadAnalysis,
    TResult? Function(_LoadHistory value)? loadHistory,
  }) {
    return loadHistory?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_RunAnalysis value)? runAnalysis,
    TResult Function(_LoadAnalysis value)? loadAnalysis,
    TResult Function(_LoadHistory value)? loadHistory,
    required TResult orElse(),
  }) {
    if (loadHistory != null) {
      return loadHistory(this);
    }
    return orElse();
  }
}

abstract class _LoadHistory implements AnalysisEvent {
  const factory _LoadHistory() = _$LoadHistoryImpl;
}
