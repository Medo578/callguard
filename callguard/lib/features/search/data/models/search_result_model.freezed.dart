// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_result_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SearchResultModel _$SearchResultModelFromJson(Map<String, dynamic> json) {
  return _SearchResultModel.fromJson(json);
}

/// @nodoc
mixin _$SearchResultModel {
  String get phoneNumber => throw _privateConstructorUsedError;
  String? get displayName => throw _privateConstructorUsedError;
  String? get photoUrl => throw _privateConstructorUsedError;
  SpamInfoModel? get spamInfo => throw _privateConstructorUsedError;
  String? get businessName => throw _privateConstructorUsedError;
  String? get businessCategory => throw _privateConstructorUsedError;
  bool get isVerified => throw _privateConstructorUsedError;
  DateTime get lastUpdated => throw _privateConstructorUsedError;

  /// Serializes this SearchResultModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SearchResultModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SearchResultModelCopyWith<SearchResultModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchResultModelCopyWith<$Res> {
  factory $SearchResultModelCopyWith(
    SearchResultModel value,
    $Res Function(SearchResultModel) then,
  ) = _$SearchResultModelCopyWithImpl<$Res, SearchResultModel>;
  @useResult
  $Res call({
    String phoneNumber,
    String? displayName,
    String? photoUrl,
    SpamInfoModel? spamInfo,
    String? businessName,
    String? businessCategory,
    bool isVerified,
    DateTime lastUpdated,
  });

  $SpamInfoModelCopyWith<$Res>? get spamInfo;
}

/// @nodoc
class _$SearchResultModelCopyWithImpl<$Res, $Val extends SearchResultModel>
    implements $SearchResultModelCopyWith<$Res> {
  _$SearchResultModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchResultModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneNumber = null,
    Object? displayName = freezed,
    Object? photoUrl = freezed,
    Object? spamInfo = freezed,
    Object? businessName = freezed,
    Object? businessCategory = freezed,
    Object? isVerified = null,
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
            spamInfo: freezed == spamInfo
                ? _value.spamInfo
                : spamInfo // ignore: cast_nullable_to_non_nullable
                      as SpamInfoModel?,
            businessName: freezed == businessName
                ? _value.businessName
                : businessName // ignore: cast_nullable_to_non_nullable
                      as String?,
            businessCategory: freezed == businessCategory
                ? _value.businessCategory
                : businessCategory // ignore: cast_nullable_to_non_nullable
                      as String?,
            isVerified: null == isVerified
                ? _value.isVerified
                : isVerified // ignore: cast_nullable_to_non_nullable
                      as bool,
            lastUpdated: null == lastUpdated
                ? _value.lastUpdated
                : lastUpdated // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }

  /// Create a copy of SearchResultModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SpamInfoModelCopyWith<$Res>? get spamInfo {
    if (_value.spamInfo == null) {
      return null;
    }

    return $SpamInfoModelCopyWith<$Res>(_value.spamInfo!, (value) {
      return _then(_value.copyWith(spamInfo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SearchResultModelImplCopyWith<$Res>
    implements $SearchResultModelCopyWith<$Res> {
  factory _$$SearchResultModelImplCopyWith(
    _$SearchResultModelImpl value,
    $Res Function(_$SearchResultModelImpl) then,
  ) = __$$SearchResultModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String phoneNumber,
    String? displayName,
    String? photoUrl,
    SpamInfoModel? spamInfo,
    String? businessName,
    String? businessCategory,
    bool isVerified,
    DateTime lastUpdated,
  });

  @override
  $SpamInfoModelCopyWith<$Res>? get spamInfo;
}

/// @nodoc
class __$$SearchResultModelImplCopyWithImpl<$Res>
    extends _$SearchResultModelCopyWithImpl<$Res, _$SearchResultModelImpl>
    implements _$$SearchResultModelImplCopyWith<$Res> {
  __$$SearchResultModelImplCopyWithImpl(
    _$SearchResultModelImpl _value,
    $Res Function(_$SearchResultModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SearchResultModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneNumber = null,
    Object? displayName = freezed,
    Object? photoUrl = freezed,
    Object? spamInfo = freezed,
    Object? businessName = freezed,
    Object? businessCategory = freezed,
    Object? isVerified = null,
    Object? lastUpdated = null,
  }) {
    return _then(
      _$SearchResultModelImpl(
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
        spamInfo: freezed == spamInfo
            ? _value.spamInfo
            : spamInfo // ignore: cast_nullable_to_non_nullable
                  as SpamInfoModel?,
        businessName: freezed == businessName
            ? _value.businessName
            : businessName // ignore: cast_nullable_to_non_nullable
                  as String?,
        businessCategory: freezed == businessCategory
            ? _value.businessCategory
            : businessCategory // ignore: cast_nullable_to_non_nullable
                  as String?,
        isVerified: null == isVerified
            ? _value.isVerified
            : isVerified // ignore: cast_nullable_to_non_nullable
                  as bool,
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
class _$SearchResultModelImpl implements _SearchResultModel {
  const _$SearchResultModelImpl({
    required this.phoneNumber,
    this.displayName,
    this.photoUrl,
    this.spamInfo,
    this.businessName,
    this.businessCategory,
    this.isVerified = false,
    required this.lastUpdated,
  });

  factory _$SearchResultModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SearchResultModelImplFromJson(json);

  @override
  final String phoneNumber;
  @override
  final String? displayName;
  @override
  final String? photoUrl;
  @override
  final SpamInfoModel? spamInfo;
  @override
  final String? businessName;
  @override
  final String? businessCategory;
  @override
  @JsonKey()
  final bool isVerified;
  @override
  final DateTime lastUpdated;

  @override
  String toString() {
    return 'SearchResultModel(phoneNumber: $phoneNumber, displayName: $displayName, photoUrl: $photoUrl, spamInfo: $spamInfo, businessName: $businessName, businessCategory: $businessCategory, isVerified: $isVerified, lastUpdated: $lastUpdated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchResultModelImpl &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl) &&
            (identical(other.spamInfo, spamInfo) ||
                other.spamInfo == spamInfo) &&
            (identical(other.businessName, businessName) ||
                other.businessName == businessName) &&
            (identical(other.businessCategory, businessCategory) ||
                other.businessCategory == businessCategory) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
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
    spamInfo,
    businessName,
    businessCategory,
    isVerified,
    lastUpdated,
  );

  /// Create a copy of SearchResultModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchResultModelImplCopyWith<_$SearchResultModelImpl> get copyWith =>
      __$$SearchResultModelImplCopyWithImpl<_$SearchResultModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SearchResultModelImplToJson(this);
  }
}

abstract class _SearchResultModel implements SearchResultModel {
  const factory _SearchResultModel({
    required final String phoneNumber,
    final String? displayName,
    final String? photoUrl,
    final SpamInfoModel? spamInfo,
    final String? businessName,
    final String? businessCategory,
    final bool isVerified,
    required final DateTime lastUpdated,
  }) = _$SearchResultModelImpl;

  factory _SearchResultModel.fromJson(Map<String, dynamic> json) =
      _$SearchResultModelImpl.fromJson;

  @override
  String get phoneNumber;
  @override
  String? get displayName;
  @override
  String? get photoUrl;
  @override
  SpamInfoModel? get spamInfo;
  @override
  String? get businessName;
  @override
  String? get businessCategory;
  @override
  bool get isVerified;
  @override
  DateTime get lastUpdated;

  /// Create a copy of SearchResultModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchResultModelImplCopyWith<_$SearchResultModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
