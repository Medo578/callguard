// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reputation_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ReputationModel _$ReputationModelFromJson(Map<String, dynamic> json) {
  return _ReputationModel.fromJson(json);
}

/// @nodoc
mixin _$ReputationModel {
  String get phoneNumber => throw _privateConstructorUsedError;
  String? get displayName => throw _privateConstructorUsedError;
  int get confidenceScore => throw _privateConstructorUsedError;
  int get spamScore => throw _privateConstructorUsedError;
  int get reportsCount => throw _privateConstructorUsedError;
  String get verificationLevel => throw _privateConstructorUsedError;
  DateTime get lastUpdated => throw _privateConstructorUsedError;

  /// Serializes this ReputationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReputationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReputationModelCopyWith<ReputationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReputationModelCopyWith<$Res> {
  factory $ReputationModelCopyWith(
    ReputationModel value,
    $Res Function(ReputationModel) then,
  ) = _$ReputationModelCopyWithImpl<$Res, ReputationModel>;
  @useResult
  $Res call({
    String phoneNumber,
    String? displayName,
    int confidenceScore,
    int spamScore,
    int reportsCount,
    String verificationLevel,
    DateTime lastUpdated,
  });
}

/// @nodoc
class _$ReputationModelCopyWithImpl<$Res, $Val extends ReputationModel>
    implements $ReputationModelCopyWith<$Res> {
  _$ReputationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReputationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneNumber = null,
    Object? displayName = freezed,
    Object? confidenceScore = null,
    Object? spamScore = null,
    Object? reportsCount = null,
    Object? verificationLevel = null,
    Object? lastUpdated = null,
  }) {
    return _then(
      _value.copyWith(
            phoneNumber: null == phoneNumber
                ? _value.phoneNumber
                : phoneNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            displayName: freezed == displayName
                ? _value.displayName
                : displayName // ignore: cast_nullable_to_non_nullable
                      as String?,
            confidenceScore: null == confidenceScore
                ? _value.confidenceScore
                : confidenceScore // ignore: cast_nullable_to_non_nullable
                      as int,
            spamScore: null == spamScore
                ? _value.spamScore
                : spamScore // ignore: cast_nullable_to_non_nullable
                      as int,
            reportsCount: null == reportsCount
                ? _value.reportsCount
                : reportsCount // ignore: cast_nullable_to_non_nullable
                      as int,
            verificationLevel: null == verificationLevel
                ? _value.verificationLevel
                : verificationLevel // ignore: cast_nullable_to_non_nullable
                      as String,
            lastUpdated: null == lastUpdated
                ? _value.lastUpdated
                : lastUpdated // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReputationModelImplCopyWith<$Res>
    implements $ReputationModelCopyWith<$Res> {
  factory _$$ReputationModelImplCopyWith(
    _$ReputationModelImpl value,
    $Res Function(_$ReputationModelImpl) then,
  ) = __$$ReputationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String phoneNumber,
    String? displayName,
    int confidenceScore,
    int spamScore,
    int reportsCount,
    String verificationLevel,
    DateTime lastUpdated,
  });
}

/// @nodoc
class __$$ReputationModelImplCopyWithImpl<$Res>
    extends _$ReputationModelCopyWithImpl<$Res, _$ReputationModelImpl>
    implements _$$ReputationModelImplCopyWith<$Res> {
  __$$ReputationModelImplCopyWithImpl(
    _$ReputationModelImpl _value,
    $Res Function(_$ReputationModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReputationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneNumber = null,
    Object? displayName = freezed,
    Object? confidenceScore = null,
    Object? spamScore = null,
    Object? reportsCount = null,
    Object? verificationLevel = null,
    Object? lastUpdated = null,
  }) {
    return _then(
      _$ReputationModelImpl(
        phoneNumber: null == phoneNumber
            ? _value.phoneNumber
            : phoneNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        displayName: freezed == displayName
            ? _value.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String?,
        confidenceScore: null == confidenceScore
            ? _value.confidenceScore
            : confidenceScore // ignore: cast_nullable_to_non_nullable
                  as int,
        spamScore: null == spamScore
            ? _value.spamScore
            : spamScore // ignore: cast_nullable_to_non_nullable
                  as int,
        reportsCount: null == reportsCount
            ? _value.reportsCount
            : reportsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        verificationLevel: null == verificationLevel
            ? _value.verificationLevel
            : verificationLevel // ignore: cast_nullable_to_non_nullable
                  as String,
        lastUpdated: null == lastUpdated
            ? _value.lastUpdated
            : lastUpdated // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReputationModelImpl implements _ReputationModel {
  const _$ReputationModelImpl({
    required this.phoneNumber,
    this.displayName,
    this.confidenceScore = 0,
    this.spamScore = 0,
    this.reportsCount = 0,
    this.verificationLevel = 'unverified',
    required this.lastUpdated,
  });

  factory _$ReputationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReputationModelImplFromJson(json);

  @override
  final String phoneNumber;
  @override
  final String? displayName;
  @override
  @JsonKey()
  final int confidenceScore;
  @override
  @JsonKey()
  final int spamScore;
  @override
  @JsonKey()
  final int reportsCount;
  @override
  @JsonKey()
  final String verificationLevel;
  @override
  final DateTime lastUpdated;

  @override
  String toString() {
    return 'ReputationModel(phoneNumber: $phoneNumber, displayName: $displayName, confidenceScore: $confidenceScore, spamScore: $spamScore, reportsCount: $reportsCount, verificationLevel: $verificationLevel, lastUpdated: $lastUpdated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReputationModelImpl &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.confidenceScore, confidenceScore) ||
                other.confidenceScore == confidenceScore) &&
            (identical(other.spamScore, spamScore) ||
                other.spamScore == spamScore) &&
            (identical(other.reportsCount, reportsCount) ||
                other.reportsCount == reportsCount) &&
            (identical(other.verificationLevel, verificationLevel) ||
                other.verificationLevel == verificationLevel) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    phoneNumber,
    displayName,
    confidenceScore,
    spamScore,
    reportsCount,
    verificationLevel,
    lastUpdated,
  );

  /// Create a copy of ReputationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReputationModelImplCopyWith<_$ReputationModelImpl> get copyWith =>
      __$$ReputationModelImplCopyWithImpl<_$ReputationModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ReputationModelImplToJson(this);
  }
}

abstract class _ReputationModel implements ReputationModel {
  const factory _ReputationModel({
    required final String phoneNumber,
    final String? displayName,
    final int confidenceScore,
    final int spamScore,
    final int reportsCount,
    final String verificationLevel,
    required final DateTime lastUpdated,
  }) = _$ReputationModelImpl;

  factory _ReputationModel.fromJson(Map<String, dynamic> json) =
      _$ReputationModelImpl.fromJson;

  @override
  String get phoneNumber;
  @override
  String? get displayName;
  @override
  int get confidenceScore;
  @override
  int get spamScore;
  @override
  int get reportsCount;
  @override
  String get verificationLevel;
  @override
  DateTime get lastUpdated;

  /// Create a copy of ReputationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReputationModelImplCopyWith<_$ReputationModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
