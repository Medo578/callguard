// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reported_number_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ReportedNumberModel _$ReportedNumberModelFromJson(Map<String, dynamic> json) {
  return _ReportedNumberModel.fromJson(json);
}

/// @nodoc
mixin _$ReportedNumberModel {
  String get phoneNumber => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  int get spamScore => throw _privateConstructorUsedError;
  int get confidenceScore => throw _privateConstructorUsedError;
  int get reportsCount => throw _privateConstructorUsedError;
  bool get isVerified => throw _privateConstructorUsedError;
  bool get isBlocked => throw _privateConstructorUsedError;
  DateTime get lastReportedAt => throw _privateConstructorUsedError;

  /// Serializes this ReportedNumberModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReportedNumberModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReportedNumberModelCopyWith<ReportedNumberModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReportedNumberModelCopyWith<$Res> {
  factory $ReportedNumberModelCopyWith(
    ReportedNumberModel value,
    $Res Function(ReportedNumberModel) then,
  ) = _$ReportedNumberModelCopyWithImpl<$Res, ReportedNumberModel>;
  @useResult
  $Res call({
    String phoneNumber,
    String displayName,
    int spamScore,
    int confidenceScore,
    int reportsCount,
    bool isVerified,
    bool isBlocked,
    DateTime lastReportedAt,
  });
}

/// @nodoc
class _$ReportedNumberModelCopyWithImpl<$Res, $Val extends ReportedNumberModel>
    implements $ReportedNumberModelCopyWith<$Res> {
  _$ReportedNumberModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReportedNumberModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneNumber = null,
    Object? displayName = null,
    Object? spamScore = null,
    Object? confidenceScore = null,
    Object? reportsCount = null,
    Object? isVerified = null,
    Object? isBlocked = null,
    Object? lastReportedAt = null,
  }) {
    return _then(
      _value.copyWith(
            phoneNumber: null == phoneNumber
                ? _value.phoneNumber
                : phoneNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            displayName: null == displayName
                ? _value.displayName
                : displayName // ignore: cast_nullable_to_non_nullable
                      as String,
            spamScore: null == spamScore
                ? _value.spamScore
                : spamScore // ignore: cast_nullable_to_non_nullable
                      as int,
            confidenceScore: null == confidenceScore
                ? _value.confidenceScore
                : confidenceScore // ignore: cast_nullable_to_non_nullable
                      as int,
            reportsCount: null == reportsCount
                ? _value.reportsCount
                : reportsCount // ignore: cast_nullable_to_non_nullable
                      as int,
            isVerified: null == isVerified
                ? _value.isVerified
                : isVerified // ignore: cast_nullable_to_non_nullable
                      as bool,
            isBlocked: null == isBlocked
                ? _value.isBlocked
                : isBlocked // ignore: cast_nullable_to_non_nullable
                      as bool,
            lastReportedAt: null == lastReportedAt
                ? _value.lastReportedAt
                : lastReportedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReportedNumberModelImplCopyWith<$Res>
    implements $ReportedNumberModelCopyWith<$Res> {
  factory _$$ReportedNumberModelImplCopyWith(
    _$ReportedNumberModelImpl value,
    $Res Function(_$ReportedNumberModelImpl) then,
  ) = __$$ReportedNumberModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String phoneNumber,
    String displayName,
    int spamScore,
    int confidenceScore,
    int reportsCount,
    bool isVerified,
    bool isBlocked,
    DateTime lastReportedAt,
  });
}

/// @nodoc
class __$$ReportedNumberModelImplCopyWithImpl<$Res>
    extends _$ReportedNumberModelCopyWithImpl<$Res, _$ReportedNumberModelImpl>
    implements _$$ReportedNumberModelImplCopyWith<$Res> {
  __$$ReportedNumberModelImplCopyWithImpl(
    _$ReportedNumberModelImpl _value,
    $Res Function(_$ReportedNumberModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReportedNumberModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneNumber = null,
    Object? displayName = null,
    Object? spamScore = null,
    Object? confidenceScore = null,
    Object? reportsCount = null,
    Object? isVerified = null,
    Object? isBlocked = null,
    Object? lastReportedAt = null,
  }) {
    return _then(
      _$ReportedNumberModelImpl(
        phoneNumber: null == phoneNumber
            ? _value.phoneNumber
            : phoneNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        displayName: null == displayName
            ? _value.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String,
        spamScore: null == spamScore
            ? _value.spamScore
            : spamScore // ignore: cast_nullable_to_non_nullable
                  as int,
        confidenceScore: null == confidenceScore
            ? _value.confidenceScore
            : confidenceScore // ignore: cast_nullable_to_non_nullable
                  as int,
        reportsCount: null == reportsCount
            ? _value.reportsCount
            : reportsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        isVerified: null == isVerified
            ? _value.isVerified
            : isVerified // ignore: cast_nullable_to_non_nullable
                  as bool,
        isBlocked: null == isBlocked
            ? _value.isBlocked
            : isBlocked // ignore: cast_nullable_to_non_nullable
                  as bool,
        lastReportedAt: null == lastReportedAt
            ? _value.lastReportedAt
            : lastReportedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReportedNumberModelImpl implements _ReportedNumberModel {
  const _$ReportedNumberModelImpl({
    required this.phoneNumber,
    required this.displayName,
    this.spamScore = 0,
    this.confidenceScore = 0,
    this.reportsCount = 0,
    this.isVerified = false,
    this.isBlocked = false,
    required this.lastReportedAt,
  });

  factory _$ReportedNumberModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReportedNumberModelImplFromJson(json);

  @override
  final String phoneNumber;
  @override
  final String displayName;
  @override
  @JsonKey()
  final int spamScore;
  @override
  @JsonKey()
  final int confidenceScore;
  @override
  @JsonKey()
  final int reportsCount;
  @override
  @JsonKey()
  final bool isVerified;
  @override
  @JsonKey()
  final bool isBlocked;
  @override
  final DateTime lastReportedAt;

  @override
  String toString() {
    return 'ReportedNumberModel(phoneNumber: $phoneNumber, displayName: $displayName, spamScore: $spamScore, confidenceScore: $confidenceScore, reportsCount: $reportsCount, isVerified: $isVerified, isBlocked: $isBlocked, lastReportedAt: $lastReportedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReportedNumberModelImpl &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.spamScore, spamScore) ||
                other.spamScore == spamScore) &&
            (identical(other.confidenceScore, confidenceScore) ||
                other.confidenceScore == confidenceScore) &&
            (identical(other.reportsCount, reportsCount) ||
                other.reportsCount == reportsCount) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.isBlocked, isBlocked) ||
                other.isBlocked == isBlocked) &&
            (identical(other.lastReportedAt, lastReportedAt) ||
                other.lastReportedAt == lastReportedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    phoneNumber,
    displayName,
    spamScore,
    confidenceScore,
    reportsCount,
    isVerified,
    isBlocked,
    lastReportedAt,
  );

  /// Create a copy of ReportedNumberModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReportedNumberModelImplCopyWith<_$ReportedNumberModelImpl> get copyWith =>
      __$$ReportedNumberModelImplCopyWithImpl<_$ReportedNumberModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ReportedNumberModelImplToJson(this);
  }
}

abstract class _ReportedNumberModel implements ReportedNumberModel {
  const factory _ReportedNumberModel({
    required final String phoneNumber,
    required final String displayName,
    final int spamScore,
    final int confidenceScore,
    final int reportsCount,
    final bool isVerified,
    final bool isBlocked,
    required final DateTime lastReportedAt,
  }) = _$ReportedNumberModelImpl;

  factory _ReportedNumberModel.fromJson(Map<String, dynamic> json) =
      _$ReportedNumberModelImpl.fromJson;

  @override
  String get phoneNumber;
  @override
  String get displayName;
  @override
  int get spamScore;
  @override
  int get confidenceScore;
  @override
  int get reportsCount;
  @override
  bool get isVerified;
  @override
  bool get isBlocked;
  @override
  DateTime get lastReportedAt;

  /// Create a copy of ReportedNumberModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReportedNumberModelImplCopyWith<_$ReportedNumberModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
