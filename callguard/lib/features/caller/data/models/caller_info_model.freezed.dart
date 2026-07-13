// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'caller_info_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CallerInfoModel _$CallerInfoModelFromJson(Map<String, dynamic> json) {
  return _CallerInfoModel.fromJson(json);
}

/// @nodoc
mixin _$CallerInfoModel {
  String get phoneNumber => throw _privateConstructorUsedError;
  String? get displayName => throw _privateConstructorUsedError;
  String? get photoUrl => throw _privateConstructorUsedError;
  String? get businessName => throw _privateConstructorUsedError;
  String? get businessCategory => throw _privateConstructorUsedError;
  bool get isSpam => throw _privateConstructorUsedError;
  int get spamScore => throw _privateConstructorUsedError;
  int get confidenceScore => throw _privateConstructorUsedError;
  bool get isVerified => throw _privateConstructorUsedError;
  int get reportsCount => throw _privateConstructorUsedError;
  DateTime get lastUpdated => throw _privateConstructorUsedError;

  /// Serializes this CallerInfoModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CallerInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CallerInfoModelCopyWith<CallerInfoModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CallerInfoModelCopyWith<$Res> {
  factory $CallerInfoModelCopyWith(
    CallerInfoModel value,
    $Res Function(CallerInfoModel) then,
  ) = _$CallerInfoModelCopyWithImpl<$Res, CallerInfoModel>;
  @useResult
  $Res call({
    String phoneNumber,
    String? displayName,
    String? photoUrl,
    String? businessName,
    String? businessCategory,
    bool isSpam,
    int spamScore,
    int confidenceScore,
    bool isVerified,
    int reportsCount,
    DateTime lastUpdated,
  });
}

/// @nodoc
class _$CallerInfoModelCopyWithImpl<$Res, $Val extends CallerInfoModel>
    implements $CallerInfoModelCopyWith<$Res> {
  _$CallerInfoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CallerInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneNumber = null,
    Object? displayName = freezed,
    Object? photoUrl = freezed,
    Object? businessName = freezed,
    Object? businessCategory = freezed,
    Object? isSpam = null,
    Object? spamScore = null,
    Object? confidenceScore = null,
    Object? isVerified = null,
    Object? reportsCount = null,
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
            photoUrl: freezed == photoUrl
                ? _value.photoUrl
                : photoUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            businessName: freezed == businessName
                ? _value.businessName
                : businessName // ignore: cast_nullable_to_non_nullable
                      as String?,
            businessCategory: freezed == businessCategory
                ? _value.businessCategory
                : businessCategory // ignore: cast_nullable_to_non_nullable
                      as String?,
            isSpam: null == isSpam
                ? _value.isSpam
                : isSpam // ignore: cast_nullable_to_non_nullable
                      as bool,
            spamScore: null == spamScore
                ? _value.spamScore
                : spamScore // ignore: cast_nullable_to_non_nullable
                      as int,
            confidenceScore: null == confidenceScore
                ? _value.confidenceScore
                : confidenceScore // ignore: cast_nullable_to_non_nullable
                      as int,
            isVerified: null == isVerified
                ? _value.isVerified
                : isVerified // ignore: cast_nullable_to_non_nullable
                      as bool,
            reportsCount: null == reportsCount
                ? _value.reportsCount
                : reportsCount // ignore: cast_nullable_to_non_nullable
                      as int,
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
abstract class _$$CallerInfoModelImplCopyWith<$Res>
    implements $CallerInfoModelCopyWith<$Res> {
  factory _$$CallerInfoModelImplCopyWith(
    _$CallerInfoModelImpl value,
    $Res Function(_$CallerInfoModelImpl) then,
  ) = __$$CallerInfoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String phoneNumber,
    String? displayName,
    String? photoUrl,
    String? businessName,
    String? businessCategory,
    bool isSpam,
    int spamScore,
    int confidenceScore,
    bool isVerified,
    int reportsCount,
    DateTime lastUpdated,
  });
}

/// @nodoc
class __$$CallerInfoModelImplCopyWithImpl<$Res>
    extends _$CallerInfoModelCopyWithImpl<$Res, _$CallerInfoModelImpl>
    implements _$$CallerInfoModelImplCopyWith<$Res> {
  __$$CallerInfoModelImplCopyWithImpl(
    _$CallerInfoModelImpl _value,
    $Res Function(_$CallerInfoModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CallerInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneNumber = null,
    Object? displayName = freezed,
    Object? photoUrl = freezed,
    Object? businessName = freezed,
    Object? businessCategory = freezed,
    Object? isSpam = null,
    Object? spamScore = null,
    Object? confidenceScore = null,
    Object? isVerified = null,
    Object? reportsCount = null,
    Object? lastUpdated = null,
  }) {
    return _then(
      _$CallerInfoModelImpl(
        phoneNumber: null == phoneNumber
            ? _value.phoneNumber
            : phoneNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        displayName: freezed == displayName
            ? _value.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String?,
        photoUrl: freezed == photoUrl
            ? _value.photoUrl
            : photoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        businessName: freezed == businessName
            ? _value.businessName
            : businessName // ignore: cast_nullable_to_non_nullable
                  as String?,
        businessCategory: freezed == businessCategory
            ? _value.businessCategory
            : businessCategory // ignore: cast_nullable_to_non_nullable
                  as String?,
        isSpam: null == isSpam
            ? _value.isSpam
            : isSpam // ignore: cast_nullable_to_non_nullable
                  as bool,
        spamScore: null == spamScore
            ? _value.spamScore
            : spamScore // ignore: cast_nullable_to_non_nullable
                  as int,
        confidenceScore: null == confidenceScore
            ? _value.confidenceScore
            : confidenceScore // ignore: cast_nullable_to_non_nullable
                  as int,
        isVerified: null == isVerified
            ? _value.isVerified
            : isVerified // ignore: cast_nullable_to_non_nullable
                  as bool,
        reportsCount: null == reportsCount
            ? _value.reportsCount
            : reportsCount // ignore: cast_nullable_to_non_nullable
                  as int,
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
class _$CallerInfoModelImpl implements _CallerInfoModel {
  const _$CallerInfoModelImpl({
    required this.phoneNumber,
    this.displayName,
    this.photoUrl,
    this.businessName,
    this.businessCategory,
    this.isSpam = false,
    this.spamScore = 0,
    this.confidenceScore = 0,
    this.isVerified = false,
    this.reportsCount = 0,
    required this.lastUpdated,
  });

  factory _$CallerInfoModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CallerInfoModelImplFromJson(json);

  @override
  final String phoneNumber;
  @override
  final String? displayName;
  @override
  final String? photoUrl;
  @override
  final String? businessName;
  @override
  final String? businessCategory;
  @override
  @JsonKey()
  final bool isSpam;
  @override
  @JsonKey()
  final int spamScore;
  @override
  @JsonKey()
  final int confidenceScore;
  @override
  @JsonKey()
  final bool isVerified;
  @override
  @JsonKey()
  final int reportsCount;
  @override
  final DateTime lastUpdated;

  @override
  String toString() {
    return 'CallerInfoModel(phoneNumber: $phoneNumber, displayName: $displayName, photoUrl: $photoUrl, businessName: $businessName, businessCategory: $businessCategory, isSpam: $isSpam, spamScore: $spamScore, confidenceScore: $confidenceScore, isVerified: $isVerified, reportsCount: $reportsCount, lastUpdated: $lastUpdated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CallerInfoModelImpl &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl) &&
            (identical(other.businessName, businessName) ||
                other.businessName == businessName) &&
            (identical(other.businessCategory, businessCategory) ||
                other.businessCategory == businessCategory) &&
            (identical(other.isSpam, isSpam) || other.isSpam == isSpam) &&
            (identical(other.spamScore, spamScore) ||
                other.spamScore == spamScore) &&
            (identical(other.confidenceScore, confidenceScore) ||
                other.confidenceScore == confidenceScore) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.reportsCount, reportsCount) ||
                other.reportsCount == reportsCount) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    phoneNumber,
    displayName,
    photoUrl,
    businessName,
    businessCategory,
    isSpam,
    spamScore,
    confidenceScore,
    isVerified,
    reportsCount,
    lastUpdated,
  );

  /// Create a copy of CallerInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CallerInfoModelImplCopyWith<_$CallerInfoModelImpl> get copyWith =>
      __$$CallerInfoModelImplCopyWithImpl<_$CallerInfoModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CallerInfoModelImplToJson(this);
  }
}

abstract class _CallerInfoModel implements CallerInfoModel {
  const factory _CallerInfoModel({
    required final String phoneNumber,
    final String? displayName,
    final String? photoUrl,
    final String? businessName,
    final String? businessCategory,
    final bool isSpam,
    final int spamScore,
    final int confidenceScore,
    final bool isVerified,
    final int reportsCount,
    required final DateTime lastUpdated,
  }) = _$CallerInfoModelImpl;

  factory _CallerInfoModel.fromJson(Map<String, dynamic> json) =
      _$CallerInfoModelImpl.fromJson;

  @override
  String get phoneNumber;
  @override
  String? get displayName;
  @override
  String? get photoUrl;
  @override
  String? get businessName;
  @override
  String? get businessCategory;
  @override
  bool get isSpam;
  @override
  int get spamScore;
  @override
  int get confidenceScore;
  @override
  bool get isVerified;
  @override
  int get reportsCount;
  @override
  DateTime get lastUpdated;

  /// Create a copy of CallerInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CallerInfoModelImplCopyWith<_$CallerInfoModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
