// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'spam_info_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SpamInfoModel _$SpamInfoModelFromJson(Map<String, dynamic> json) {
  return _SpamInfoModel.fromJson(json);
}

/// @nodoc
mixin _$SpamInfoModel {
  bool get isSpam => throw _privateConstructorUsedError;
  int get spamScore => throw _privateConstructorUsedError;
  int get reportCount => throw _privateConstructorUsedError;
  String? get spamCategory => throw _privateConstructorUsedError;
  int get confidenceScore => throw _privateConstructorUsedError;

  /// Serializes this SpamInfoModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SpamInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpamInfoModelCopyWith<SpamInfoModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpamInfoModelCopyWith<$Res> {
  factory $SpamInfoModelCopyWith(
    SpamInfoModel value,
    $Res Function(SpamInfoModel) then,
  ) = _$SpamInfoModelCopyWithImpl<$Res, SpamInfoModel>;
  @useResult
  $Res call({
    bool isSpam,
    int spamScore,
    int reportCount,
    String? spamCategory,
    int confidenceScore,
  });
}

/// @nodoc
class _$SpamInfoModelCopyWithImpl<$Res, $Val extends SpamInfoModel>
    implements $SpamInfoModelCopyWith<$Res> {
  _$SpamInfoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpamInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isSpam = null,
    Object? spamScore = null,
    Object? reportCount = null,
    Object? spamCategory = freezed,
    Object? confidenceScore = null,
  }) {
    return _then(
      _value.copyWith(
            isSpam: null == isSpam
                ? _value.isSpam
                : isSpam // ignore: cast_nullable_to_non_nullable
                      as bool,
            spamScore: null == spamScore
                ? _value.spamScore
                : spamScore // ignore: cast_nullable_to_non_nullable
                      as int,
            reportCount: null == reportCount
                ? _value.reportCount
                : reportCount // ignore: cast_nullable_to_non_nullable
                      as int,
            spamCategory: freezed == spamCategory
                ? _value.spamCategory
                : spamCategory // ignore: cast_nullable_to_non_nullable
                      as String?,
            confidenceScore: null == confidenceScore
                ? _value.confidenceScore
                : confidenceScore // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SpamInfoModelImplCopyWith<$Res>
    implements $SpamInfoModelCopyWith<$Res> {
  factory _$$SpamInfoModelImplCopyWith(
    _$SpamInfoModelImpl value,
    $Res Function(_$SpamInfoModelImpl) then,
  ) = __$$SpamInfoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool isSpam,
    int spamScore,
    int reportCount,
    String? spamCategory,
    int confidenceScore,
  });
}

/// @nodoc
class __$$SpamInfoModelImplCopyWithImpl<$Res>
    extends _$SpamInfoModelCopyWithImpl<$Res, _$SpamInfoModelImpl>
    implements _$$SpamInfoModelImplCopyWith<$Res> {
  __$$SpamInfoModelImplCopyWithImpl(
    _$SpamInfoModelImpl _value,
    $Res Function(_$SpamInfoModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SpamInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isSpam = null,
    Object? spamScore = null,
    Object? reportCount = null,
    Object? spamCategory = freezed,
    Object? confidenceScore = null,
  }) {
    return _then(
      _$SpamInfoModelImpl(
        isSpam: null == isSpam
            ? _value.isSpam
            : isSpam // ignore: cast_nullable_to_non_nullable
                  as bool,
        spamScore: null == spamScore
            ? _value.spamScore
            : spamScore // ignore: cast_nullable_to_non_nullable
                  as int,
        reportCount: null == reportCount
            ? _value.reportCount
            : reportCount // ignore: cast_nullable_to_non_nullable
                  as int,
        spamCategory: freezed == spamCategory
            ? _value.spamCategory
            : spamCategory // ignore: cast_nullable_to_non_nullable
                  as String?,
        confidenceScore: null == confidenceScore
            ? _value.confidenceScore
            : confidenceScore // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SpamInfoModelImpl implements _SpamInfoModel {
  const _$SpamInfoModelImpl({
    this.isSpam = false,
    this.spamScore = 0,
    this.reportCount = 0,
    this.spamCategory,
    this.confidenceScore = 0,
  });

  factory _$SpamInfoModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpamInfoModelImplFromJson(json);

  @override
  @JsonKey()
  final bool isSpam;
  @override
  @JsonKey()
  final int spamScore;
  @override
  @JsonKey()
  final int reportCount;
  @override
  final String? spamCategory;
  @override
  @JsonKey()
  final int confidenceScore;

  @override
  String toString() {
    return 'SpamInfoModel(isSpam: $isSpam, spamScore: $spamScore, reportCount: $reportCount, spamCategory: $spamCategory, confidenceScore: $confidenceScore)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpamInfoModelImpl &&
            (identical(other.isSpam, isSpam) || other.isSpam == isSpam) &&
            (identical(other.spamScore, spamScore) ||
                other.spamScore == spamScore) &&
            (identical(other.reportCount, reportCount) ||
                other.reportCount == reportCount) &&
            (identical(other.spamCategory, spamCategory) ||
                other.spamCategory == spamCategory) &&
            (identical(other.confidenceScore, confidenceScore) ||
                other.confidenceScore == confidenceScore));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    isSpam,
    spamScore,
    reportCount,
    spamCategory,
    confidenceScore,
  );

  /// Create a copy of SpamInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpamInfoModelImplCopyWith<_$SpamInfoModelImpl> get copyWith =>
      __$$SpamInfoModelImplCopyWithImpl<_$SpamInfoModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SpamInfoModelImplToJson(this);
  }
}

abstract class _SpamInfoModel implements SpamInfoModel {
  const factory _SpamInfoModel({
    final bool isSpam,
    final int spamScore,
    final int reportCount,
    final String? spamCategory,
    final int confidenceScore,
  }) = _$SpamInfoModelImpl;

  factory _SpamInfoModel.fromJson(Map<String, dynamic> json) =
      _$SpamInfoModelImpl.fromJson;

  @override
  bool get isSpam;
  @override
  int get spamScore;
  @override
  int get reportCount;
  @override
  String? get spamCategory;
  @override
  int get confidenceScore;

  /// Create a copy of SpamInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpamInfoModelImplCopyWith<_$SpamInfoModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
